/// Reusable form field validators for Tara Travel.
class FormValidators {
  FormValidators._();

  static final RegExp _phoneRegex = RegExp(r'^(09|\+639)\d{9}$');
  static final RegExp _inviteCodeRegex = RegExp(r'^[A-Za-z0-9]{4,12}$');

  /// Ensures the field is not null or whitespace-only.
  static String? required(String? value, {String label = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  /// Ensures the field parses to a number strictly greater than 0.
  static String? positiveAmount(String? value, {String label = 'Amount'}) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    final cleaned = value.replaceAll(',', '').trim();
    final parsed = double.tryParse(cleaned);
    if (parsed == null || parsed <= 0) {
      return 'Enter a valid $label greater than 0';
    }
    return null;
  }

  /// Ensures the field parses to a number >= 0 (optional if empty).
  static String? nonNegativeAmount(String? value, {String label = 'Amount'}) {
    if (value == null || value.trim().isEmpty) return null;
    final cleaned = value.replaceAll(',', '').trim();
    final parsed = double.tryParse(cleaned);
    if (parsed == null || parsed < 0) {
      return 'Enter a valid $label';
    }
    return null;
  }

  /// Validates Philippine mobile numbers (09XXXXXXXXX or +639XXXXXXXXX).
  static String? phoneNumber(String? value, {bool isRequired = true}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return isRequired ? 'Phone number is required' : null;
    }
    final normalized = trimmed.replaceAll(RegExp(r'[\s\-]'), '');
    if (!_phoneRegex.hasMatch(normalized)) {
      return 'Enter a valid PH mobile number (e.g. 09171234567)';
    }
    return null;
  }

  /// Validates trip invite codes (4–12 alphanumeric characters).
  static String? inviteCode(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Invite code is required';
    }
    if (!_inviteCodeRegex.hasMatch(trimmed)) {
      return 'Invite code must be 4–12 letters or numbers';
    }
    return null;
  }

  /// Validates maximum character length.
  static String? maxLength(String? value, int max, {String label = 'Value'}) {
    if (value != null && value.trim().length > max) {
      return '$label must be at most $max characters';
    }
    return null;
  }
}
