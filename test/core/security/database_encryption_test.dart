import 'package:flutter_test/flutter_test.dart';
import 'package:tara_travel/core/middleware/audit_logger.dart';
import 'package:tara_travel/core/security/three_layer_encryption_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ThreeLayerEncryptionService - Trip Vault Encryption', () {
    final encryptionService = ThreeLayerEncryptionService.instance;
    const testTripId = 'trip-uuid-12345';
    const testMessage = 'Meet at Terminal 3 at 06:00 AM! Pack sunblock.';

    test('Trip key derivation produces distinct keys per tripId', () {
      final key1 = encryptionService.getTripSymmetricKey('trip-alpha');
      final key2 = encryptionService.getTripSymmetricKey('trip-beta');
      final key1Again = encryptionService.getTripSymmetricKey('trip-alpha');

      expect(key1.bytes, isNotEmpty);
      expect(key1.bytes.length, equals(32)); // 256-bit AES
      expect(key1.bytes, isNot(equals(key2.bytes)));
      expect(key1.bytes, equals(key1Again.bytes));
    });

    test('encryptTripData and decryptTripData roundtrip succeeds', () async {
      final encrypted =
          await encryptionService.encryptTripData(testTripId, testMessage);

      expect(encrypted, isNot(equals(testMessage)));
      expect(encrypted, contains('3L_trip_v1'));

      final decrypted =
          await encryptionService.decryptTripData(testTripId, encrypted);
      expect(decrypted, equals(testMessage));
    });

    test('encryptTripData generates unique IV per invocation (Semantic Security)',
        () async {
      final enc1 =
          await encryptionService.encryptTripData(testTripId, testMessage);
      final enc2 =
          await encryptionService.encryptTripData(testTripId, testMessage);

      expect(enc1, isNot(equals(enc2)));

      final parsed1 = ThreeLayerEncryptionResult.deserialize(enc1);
      final parsed2 = ThreeLayerEncryptionResult.deserialize(enc2);

      expect(parsed1, isNotNull);
      expect(parsed2, isNotNull);
      expect(parsed1!.layer2Iv, isNot(equals(parsed2!.layer2Iv)));
    });

    test('decryptTripData with different tripId fails to recover plaintext',
        () async {
      final encrypted =
          await encryptionService.encryptTripData(testTripId, testMessage);
      final decrypted = await encryptionService.decryptTripData(
          'different-trip-id', encrypted);

      // Decryption with incorrect trip key will either fail gracefully or not match plaintext
      expect(decrypted, isNot(equals(testMessage)));
    });

    test('decryptTripData passes legacy unencrypted plaintext through safely',
        () async {
      const legacyMessage = 'This is an old unencrypted message from 2025';
      final decrypted = await encryptionService.decryptTripData(
          testTripId, legacyMessage);

      expect(decrypted, equals(legacyMessage));
    });

    test('ThreeLayerEncryptionResult handles both 3L_v1 and 3L_trip_v1', () {
      final tripResult = ThreeLayerEncryptionResult(
        version: '3L_trip_v1',
        encryptedData: 'dummyData',
        keyId: 'kid-1',
        layer1Tag: 'tag-1',
        layer2Iv: 'iv-1',
        timestamp: DateTime.now().toIso8601String(),
      );

      final serialized = tripResult.serialize();
      final deserialized =
          ThreeLayerEncryptionResult.deserialize(serialized);

      expect(deserialized, isNotNull);
      expect(deserialized!.version, equals('3L_trip_v1'));
      expect(deserialized.encryptedData, equals('dummyData'));
    });

    test('Empty strings pass through unchanged', () async {
      final enc = await encryptionService.encryptTripData(testTripId, '');
      final dec = await encryptionService.decryptTripData(testTripId, '');

      expect(enc, equals(''));
      expect(dec, equals(''));
    });

    test('Booking references, receipt URLs, and rejection notes roundtrip via trip vault',
        () async {
      const bookingRef = 'PR-2819-FLIGHT';
      const receiptUrl =
          'https://storage.supabase.co/avatars/receipts/trip-123/receipt_17300000.png';
      const rejectionNote = 'Not within agreed travel budget limits.';

      final encRef =
          await encryptionService.encryptTripData(testTripId, bookingRef);
      final encReceipt =
          await encryptionService.encryptTripData(testTripId, receiptUrl);
      final encNote =
          await encryptionService.encryptTripData(testTripId, rejectionNote);

      expect(encRef, isNot(equals(bookingRef)));
      expect(encReceipt, isNot(equals(receiptUrl)));
      expect(encNote, isNot(equals(rejectionNote)));

      final decRef =
          await encryptionService.decryptTripData(testTripId, encRef);
      final decReceipt =
          await encryptionService.decryptTripData(testTripId, encReceipt);
      final decNote =
          await encryptionService.decryptTripData(testTripId, encNote);

      expect(decRef, equals(bookingRef));
      expect(decReceipt, equals(receiptUrl));
      expect(decNote, equals(rejectionNote));
    });

    test('AuditLogger scrubs sensitive credentials from query string paths', () {
      final sanitized = AuditLogger.instance.events;
      expect(sanitized, isNotNull);
      // Verify sanitization behavior via direct call
      AuditLogger.instance.logRequest(
        method: 'GET',
        path: '/auth/v1/user?apikey=secret_jwt_123&phone=09171234567&other=safe',
        statusCode: 200,
        latencyMs: 12,
      );

      final logged = AuditLogger.instance.events.last;
      expect(logged.path, contains('apikey=***REDACTED***'));
      expect(logged.path, contains('phone=***REDACTED***'));
      expect(logged.path, contains('other=safe'));
      expect(logged.path, isNot(contains('secret_jwt_123')));
    });
  });
}
