import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/expense_model.dart';
import '../security/three_layer_encryption_service.dart';

/// Pure Supabase data source for trip expenses.
/// All operations hit the Supabase `expenses` table directly.
/// Sensitive fields (receipt URLs, rejection notes) are encrypted using 3-Layer trip encryption.
/// RLS policies enforce row-level isolation per trip member.
class ExpenseRepository {
  final SupabaseClient _supabase = Supabase.instance.client;
  final ThreeLayerEncryptionService _encryption =
      ThreeLayerEncryptionService.instance;

  /// Session-scoped guard preventing duplicate lazy migration writes for the
  /// same expense within a single app lifecycle.
  final Set<String> _migratedExpenseIds = {};

  // ────────────────────────────────────────────────────────────────
  // READ
  // ────────────────────────────────────────────────────────────────

  /// Fetches all expenses for a trip, ordered newest first.
  /// Automatically decrypts trip-vault encrypted receipt URLs and rejection notes.
  Future<List<ExpenseModel>> getExpenses(String tripId) async {
    try {
      final response = await _supabase
          .from('expenses')
          .select()
          .eq('trip_id', tripId)
          .order('created_at', ascending: false);

      final rawList = response as List;
      return Future.wait(rawList.map((json) async {
        final map = (json as Map).cast<String, dynamic>();
        final rawReceipt = map['receipt_url']?.toString();
        final rawNote = map['rejection_note']?.toString();

        final decryptedReceipt = (rawReceipt != null && rawReceipt.isNotEmpty)
            ? await _encryption.decryptTripData(tripId, rawReceipt)
            : null;
        final decryptedNote = (rawNote != null && rawNote.isNotEmpty)
            ? await _encryption.decryptTripData(tripId, rawNote)
            : null;

        // Lazy migration: encrypt legacy plaintext fields in background
        final expenseId = map['id']?.toString() ?? '';
        _scheduleLazyMigrateExpenseField(
            expenseId, 'receipt_url', tripId, rawReceipt);
        _scheduleLazyMigrateExpenseField(
            expenseId, 'rejection_note', tripId, rawNote);

        return ExpenseModel.fromMap({
          ...map,
          if (decryptedReceipt != null) 'receipt_url': decryptedReceipt,
          if (decryptedNote != null) 'rejection_note': decryptedNote,
        });
      }));
    } on PostgrestException catch (e) {
      debugPrint('[ExpenseRepository] getExpenses PostgrestException: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('[ExpenseRepository] getExpenses error: $e');
      rethrow;
    }
  }

  // ────────────────────────────────────────────────────────────────
  // WRITE
  // ────────────────────────────────────────────────────────────────

  /// Adds a new expense to Supabase, encrypting the receipt URL via 3-Layer trip encryption.
  Future<void> addExpense(String tripId, ExpenseModel expense) async {
    try {
      final rawReceipt = expense.receiptPhotoUrl;
      final encryptedReceipt = (rawReceipt != null && rawReceipt.trim().isNotEmpty)
          ? await _encryption.encryptTripData(tripId, rawReceipt.trim())
          : null;

      await _supabase.from('expenses').insert({
        'id': expense.id,
        'trip_id': tripId,
        'description': expense.description,
        'amount': expense.amount,
        'category': expense.category.name,
        'paid_by_user_id': expense.paidById,
        'status': expense.status.name,
        'created_at': expense.date.toIso8601String(),
        'receipt_url': encryptedReceipt ?? expense.receiptPhotoUrl,
      });
    } on PostgrestException catch (e) {
      debugPrint('[ExpenseRepository] addExpense PostgrestException: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('[ExpenseRepository] addExpense error: $e');
      rethrow;
    }
  }

  /// Updates expense status (approve / reject).
  /// Encrypts rejection note via 3-Layer trip encryption.
  /// Organizer or Treasurer roles only — enforced via RLS + UI guard.
  Future<void> updateStatus(
    String expenseId,
    ExpenseStatus status, {
    String? note,
    String? tripId,
  }) async {
    try {
      String? encryptedNote = note;
      if (note != null && note.trim().isNotEmpty) {
        if (tripId != null && tripId.isNotEmpty) {
          encryptedNote = await _encryption.encryptTripData(tripId, note.trim());
        } else {
          encryptedNote = await _encryption.encryptData(note.trim());
        }
      }

      await _supabase.from('expenses').update({
        'status': status.name,
        'rejection_note': encryptedNote,
        'approved_by': _supabase.auth.currentUser?.id,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('id', expenseId);
    } on PostgrestException catch (e) {
      debugPrint('[ExpenseRepository] updateStatus PostgrestException: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('[ExpenseRepository] updateStatus error: $e');
      rethrow;
    }
  }

  /// Deletes an expense permanently from Supabase.
  Future<void> deleteExpense(String expenseId) async {
    try {
      await _supabase.from('expenses').delete().eq('id', expenseId);
    } on PostgrestException catch (e) {
      debugPrint('[ExpenseRepository] deleteExpense PostgrestException: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('[ExpenseRepository] deleteExpense error: $e');
      rethrow;
    }
  }

  // ── LAZY IN-PLACE MIGRATION ─────────────────────────────────────────────────

  /// Schedules a background encrypt-and-update for a single expense column
  /// if [rawValue] is legacy plaintext. Uses a composite key of
  /// `expenseId:field` to guard against duplicate writes within a session.
  void _scheduleLazyMigrateExpenseField(
      String expenseId, String field, String tripId, String? rawValue) {
    if (rawValue == null || rawValue.trim().isEmpty) return;
    if (ThreeLayerEncryptionResult.deserialize(rawValue) != null) return;
    final compositeKey = '$expenseId:$field';
    if (!_migratedExpenseIds.add(compositeKey)) return;

    Future.microtask(() async {
      try {
        final encrypted =
            await _encryption.encryptTripData(tripId, rawValue);
        await _supabase
            .from('expenses')
            .update({field: encrypted})
            .eq('id', expenseId);
        debugPrint(
            '[ExpenseRepository] Lazy-migrated $field for expense $expenseId.');
      } catch (e) {
        debugPrint(
            '[ExpenseRepository] Lazy migration failed for $field on expense $expenseId: $e');
      }
    });
  }
}
