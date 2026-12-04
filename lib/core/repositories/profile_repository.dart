import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../security/three_layer_encryption_service.dart';

/// Pure Supabase data source for user profiles.
/// Sensitive fields (phone, gcash_number, health_notes) are encrypted/decrypted
/// using ThreeLayerEncryptionService before writing to or reading from Supabase.
/// There is no local cache — all data comes directly from `public.users`.
class ProfileRepository {
  ProfileRepository({SupabaseClient? client}) : _clientOverride = client;

  final SupabaseClient? _clientOverride;
  SupabaseClient get _supabase => _clientOverride ?? Supabase.instance.client;
  final ThreeLayerEncryptionService _encryption =
      ThreeLayerEncryptionService.instance;

  /// Session-scoped guard preventing re-triggering lazy migration for the same
  /// user profile within a single app lifecycle.
  final Set<String> _migratedProfileIds = {};

  // ── AVATAR UPLOAD (SUPABASE STORAGE) ───────────────────────────────────────

  /// Uploads a local avatar image to Supabase Storage bucket `avatars` and
  /// returns the resulting public URL.
  ///
  /// Storage path: `{userId}/profile.{ext}`
  /// Overwrites any existing file at that path (upsert).
  /// Returns `null` if the upload fails.
  Future<String?> uploadAvatar(String userId, String localFilePath) async {
    try {
      final file = File(localFilePath);
      if (!file.existsSync()) {
        debugPrint('[ProfileRepository] uploadAvatar: file does not exist at $localFilePath');
        return null;
      }

      final ext = localFilePath.split('.').last.toLowerCase();
      final storagePath = '$userId/profile.$ext';

      await _supabase.storage.from('avatars').upload(
        storagePath,
        file,
        fileOptions: const FileOptions(upsert: true),
      );

      final publicUrl = _supabase.storage.from('avatars').getPublicUrl(storagePath);

      // Append cache-buster to force CDN/browser refresh after re-upload
      final bustedUrl = '$publicUrl?t=${DateTime.now().millisecondsSinceEpoch}';
      debugPrint('[ProfileRepository] uploadAvatar success: $bustedUrl');
      return bustedUrl;
    } on StorageException catch (e) {
      debugPrint('[ProfileRepository] uploadAvatar StorageException: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('[ProfileRepository] uploadAvatar error: $e');
      return null;
    }
  }

  /// Uploads an OTP-verified e-wallet QR code image to Supabase Storage bucket `avatars`
  /// path: `gcash_qr/{userId}.png`.
  Future<String?> uploadGcashQr(String userId, String localFilePath) async {
    try {
      final file = File(localFilePath);
      if (!file.existsSync()) {
        debugPrint('[ProfileRepository] uploadGcashQr: file does not exist at $localFilePath');
        return null;
      }

      final ext = localFilePath.split('.').last.toLowerCase();
      final storagePath = 'gcash_qr/$userId.$ext';

      await _supabase.storage.from('avatars').upload(
        storagePath,
        file,
        fileOptions: const FileOptions(upsert: true),
      );

      final publicUrl = _supabase.storage.from('avatars').getPublicUrl(storagePath);
      final bustedUrl = '$publicUrl?t=${DateTime.now().millisecondsSinceEpoch}';
      debugPrint('[ProfileRepository] uploadGcashQr success: $bustedUrl');
      return bustedUrl;
    } on StorageException catch (e) {
      debugPrint('[ProfileRepository] uploadGcashQr StorageException: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('[ProfileRepository] uploadGcashQr error: $e');
      return null;
    }
  }

  // ── REMOTE STORAGE (SUPABASE WITH 3-LAYER ENCRYPTION) ──────────────────────

  /// Fetches a user's profile from Supabase, decrypting sensitive fields.
  /// Legacy plaintext PII fields are lazily migrated to ciphertext on first read.
  Future<Map<String, dynamic>?> getRemoteProfile(String userId) async {
    try {
      final response =
          await _supabase.from('users').select().eq('id', userId).maybeSingle();
      if (response == null) return null;
      final profile = await _fromRemoteJson(response);

      // Lazy migration: re-encrypt the entire profile row if any PII field
      // was detected as legacy plaintext during deserialization.
      _scheduleLazyMigrateProfile(userId, response, profile);

      return profile;
    } on PostgrestException catch (e) {
      debugPrint('[ProfileRepository] getRemoteProfile PostgrestException: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('[ProfileRepository] getRemoteProfile error: $e');
      return null;
    }
  }

  /// Saves a user's profile to Supabase, encrypting sensitive fields.
  Future<void> saveRemoteProfile(
    String userId,
    Map<String, dynamic> data,
  ) async {
    try {
      // Seed display_name from Supabase auth metadata if local profile
      // has no meaningful name (happens on first email/password registration).
      String displayName = data['displayName'] ?? '';
      if (displayName.isEmpty || displayName == 'User') {
        final metadata = _supabase.auth.currentUser?.userMetadata;
        final metaName = metadata?['full_name'] as String? ??
            metadata?['name'] as String?;
        if (metaName != null && metaName.isNotEmpty) {
          displayName = metaName;
        }
      }

      final remoteData =
          await _toRemoteJson({...data, 'displayName': displayName});
      remoteData['id'] = userId;
      remoteData['updated_at'] = DateTime.now().toIso8601String();

      await _supabase.from('users').upsert(remoteData);
    } on PostgrestException catch (e) {
      debugPrint('[ProfileRepository] saveRemoteProfile PostgrestException: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('[ProfileRepository] saveRemoteProfile error: $e');
      rethrow;
    }
  }

  // ── SERIALISATION HELPERS ───────────────────────────────────────────────────

  Future<Map<String, dynamic>> _toRemoteJson(Map<String, dynamic> data) async {
    final healthNotes = data['healthNotes'];
    final primaryHealthNote =
        healthNotes is List && healthNotes.isNotEmpty ? '${healthNotes.first}' : '';

    final rawPhone = data['contactNumber'] as String? ?? '';
    final rawGcashNumber = data['gcashNumber'] as String? ?? '';
    final rawDob = data['dateOfBirth'] as String? ?? '';

    // Encrypt sensitive fields with 3-Layer encryption before writing at rest
    final encryptedPhone = rawPhone.isNotEmpty
        ? await _encryption.encryptData(rawPhone)
        : null;
    final encryptedGcash = rawGcashNumber.isNotEmpty
        ? await _encryption.encryptData(rawGcashNumber)
        : null;
    final encryptedHealth = primaryHealthNote.isNotEmpty
        ? await _encryption.encryptData(primaryHealthNote)
        : null;
    final encryptedDob = rawDob.trim().isNotEmpty
        ? await _encryption.encryptData(rawDob.trim())
        : null;

    return {
      'email': data['accountEmail'] ?? _supabase.auth.currentUser?.email ?? '',
      'display_name': data['displayName'] ?? '',
      'avatar_url': data['profilePhotoUrl'],
      'gcash_qr_url': data['gcashQrUrl'],
      'gcash_number': encryptedGcash ?? rawGcashNumber,
      'gcash_verified': data['gcashVerified'] ?? false,
      'gcash_verified_at': data['gcashVerifiedAt'] is DateTime
          ? (data['gcashVerifiedAt'] as DateTime).toIso8601String()
          : data['gcashVerifiedAt']?.toString(),
      'payment_provider': data['paymentProvider'] ?? 'gcash',
      'health_notes': encryptedHealth ?? primaryHealthNote,
      'allergies': healthNotes is List ? healthNotes.cast<String>() : const <String>[],
      'home_city': data['homeCity'],
      'phone': encryptedPhone ?? rawPhone,
      'share_health_with_org': data['shareHealthWithOrganizer'] ?? false,
      'blood_type': data['bloodType'],
      'hide_surname': data['hideSurname'] ?? false,
      // Persist app-specific extras encoded into the `dietary` text-array column.
      'dietary': <String>[
        if (data['homeCountry'] != null) 'country:${data['homeCountry']}',
        if (data['homeRegion'] != null) 'region:${data['homeRegion']}',
        if (data['homeBarangay'] != null) 'barangay:${data['homeBarangay']}',
        if (data['preferredCurrency'] != null)
          'currency:${data['preferredCurrency']}',
        if (data['nickname'] != null &&
            (data['nickname'] as String).trim().isNotEmpty)
          'nickname:${(data['nickname'] as String).trim()}',
        if (encryptedDob != null || (rawDob.trim().isNotEmpty))
          'dob:${encryptedDob ?? rawDob.trim()}',
        if (data['hasCompletedOnboarding'] == true) 'onboarding:completed',
        if (data['hideSurname'] == true) 'privacy:hide_surname',
      ],
    };
  }

  Future<Map<String, dynamic>> _fromRemoteJson(Map<String, dynamic> row) async {
    final dietary = (row['dietary'] as List<dynamic>? ?? const [])
        .map((e) => '$e')
        .toList();

    String? extractTag(String prefix) {
      for (final entry in dietary) {
        if (entry.startsWith(prefix)) {
          return entry.substring(prefix.length);
        }
      }
      return null;
    }

    final rawPhone = row['phone'] as String? ?? '';
    final rawGcash = row['gcash_number'] as String? ?? '';
    final rawHealth = row['health_notes'] as String? ?? '';
    final rawDobTag = extractTag('dob:');

    // Decrypt sensitive fields with 3-Layer decryption upon fetch
    final decryptedPhone = rawPhone.isNotEmpty
        ? await _encryption.decryptData(rawPhone)
        : '';
    final decryptedGcash = rawGcash.isNotEmpty
        ? await _encryption.decryptData(rawGcash)
        : '';
    final decryptedHealth = rawHealth.isNotEmpty
        ? await _encryption.decryptData(rawHealth)
        : '';
    final decryptedDob = (rawDobTag != null && rawDobTag.isNotEmpty)
        ? await _encryption.decryptData(rawDobTag)
        : null;

    final allergies =
        (row['allergies'] as List<dynamic>? ?? const []).map((e) => '$e').toList();
    final healthNotes = {
      ...allergies,
      if (decryptedHealth.isNotEmpty) decryptedHealth,
    }.toList();

    return {
      'displayName': (row['display_name'] as String?)?.trim().isNotEmpty == true
          ? row['display_name'] as String
          : null,
      'firstName': _firstNameFromDisplayName(row['display_name'] as String?),
      'homeRegion': extractTag('region:') ?? '',
      'homeCity': row['home_city'] ?? '',
      'homeBarangay': extractTag('barangay:') ?? '',
      'homeCountry': extractTag('country:') ?? 'Philippines',
      'preferredCurrency': extractTag('currency:') ?? 'PHP',
      'nickname': extractTag('nickname:'),
      'dateOfBirth': decryptedDob ?? rawDobTag,
      'bloodType': row['blood_type'] as String?,
      'profilePhotoUrl': row['avatar_url'],
      'contactNumber': decryptedPhone,
      'gcashNumber': decryptedGcash,
      'gcashQrUrl': row['gcash_qr_url'],
      'gcashVerified': row['gcash_verified'] == true,
      'gcashVerifiedAt': row['gcash_verified_at'] != null
          ? DateTime.tryParse('${row['gcash_verified_at']}')
          : null,
      'paymentProvider': row['payment_provider'] ?? 'gcash',
      'healthNotes': healthNotes,
      'shareHealthWithOrganizer': row['share_health_with_org'] ?? false,
      'hideSurname': row['hide_surname'] == true ||
          dietary.contains('privacy:hide_surname'),
      'isCloudConnected': true,
      'accountEmail': row['email'],
      'hasCompletedOnboarding': dietary.contains('onboarding:completed'),
    };
  }

  String _firstNameFromDisplayName(String? displayName) {
    if (displayName == null || displayName.trim().isEmpty) return '';
    return displayName.trim().split(' ').first;
  }

  // ── LAZY IN-PLACE MIGRATION ─────────────────────────────────────────────────

  /// Checks whether any PII field in the raw Supabase [row] is legacy plaintext.
  /// If so, fires a background re-save that will re-encrypt all sensitive fields
  /// through `_toRemoteJson` → `saveRemoteProfile`. Guarded to run at most once
  /// per user per app session.
  void _scheduleLazyMigrateProfile(
      String userId,
      Map<String, dynamic> row,
      Map<String, dynamic> decryptedProfile) {
    if (!_migratedProfileIds.add(userId)) return;

    // Check the four PII columns for legacy plaintext
    final rawPhone = row['phone'] as String? ?? '';
    final rawGcash = row['gcash_number'] as String? ?? '';
    final rawHealth = row['health_notes'] as String? ?? '';
    final dietary = (row['dietary'] as List<dynamic>? ?? const [])
        .map((e) => '$e')
        .toList();
    final rawDobTag = dietary
        .where((e) => e.startsWith('dob:'))
        .map((e) => e.substring(4))
        .firstOrNull ?? '';

    final phonePlain = rawPhone.isNotEmpty &&
        ThreeLayerEncryptionResult.deserialize(rawPhone) == null;
    final gcashPlain = rawGcash.isNotEmpty &&
        ThreeLayerEncryptionResult.deserialize(rawGcash) == null;
    final healthPlain = rawHealth.isNotEmpty &&
        ThreeLayerEncryptionResult.deserialize(rawHealth) == null;
    final dobPlain = rawDobTag.isNotEmpty &&
        ThreeLayerEncryptionResult.deserialize(rawDobTag) == null;

    if (!phonePlain && !gcashPlain && !healthPlain && !dobPlain) return;

    Future.microtask(() async {
      try {
        await saveRemoteProfile(userId, decryptedProfile);
        debugPrint(
            '[ProfileRepository] Lazy-migrated PII fields for user $userId '
            '(phone=$phonePlain, gcash=$gcashPlain, health=$healthPlain, dob=$dobPlain).');
      } catch (e) {
        debugPrint(
            '[ProfileRepository] Lazy migration failed for user $userId: $e');
      }
    });
  }

  // ── FCM DEVICE TOKEN MANAGEMENT ──────────────────────────────────────────

  /// Updates or registers the user's remote device FCM push token in `public.users`.
  Future<void> updateFcmToken(String userId, String token) async {
    try {
      await _supabase.from('users').update({
        'fcm_token': token,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', userId);
      debugPrint('[ProfileRepository] FCM token successfully updated for $userId');
    } on PostgrestException catch (e) {
      debugPrint('[ProfileRepository] updateFcmToken PostgrestException: ${e.message}');
    } catch (e) {
      debugPrint('[ProfileRepository] updateFcmToken error: $e');
    }
  }

  /// Clears the user's FCM device token upon sign-out to prevent ghost notifications.
  Future<void> clearFcmToken(String userId) async {
    try {
      await _supabase.from('users').update({
        'fcm_token': null,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', userId);
      debugPrint('[ProfileRepository] FCM token cleared for $userId');
    } on PostgrestException catch (e) {
      debugPrint('[ProfileRepository] clearFcmToken PostgrestException: ${e.message}');
    } catch (e) {
      debugPrint('[ProfileRepository] clearFcmToken error: $e');
    }
  }
}

