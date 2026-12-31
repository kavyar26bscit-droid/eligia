/// Form validation and password strength helpers for Eligia authentication.
class AuthValidators {
  AuthValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$',
  );
  static final RegExp _hasLetter = RegExp(r'[A-Za-z]');
  static final RegExp _hasDigit = RegExp(r'[0-9]');
  static final RegExp _hasUpper = RegExp(r'[A-Z]');
  static final RegExp _hasSymbol = RegExp(r'[^A-Za-z0-9]');

  static String? validateName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your full name';
    if (trimmed.length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Please enter your email address';
    if (!_emailRegex.hasMatch(trimmed)) return 'Enter a valid email address';
    return null;
  }

  static String? validatePassword(String? value, {bool forRegistration = false}) {
    final raw = value ?? '';
    if (raw.isEmpty) return 'Please enter your password';
    if (raw.length < 8) return 'Password must be at least 8 characters';
    if (forRegistration) {
      if (!_hasLetter.hasMatch(raw) || !_hasDigit.hasMatch(raw)) {
        return 'Include at least one letter and one number';
      }
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String original) {
    if ((value ?? '').isEmpty) return 'Please confirm your password';
    if (value != original) return 'Passwords do not match';
    return null;
  }

  /// Returns a score from 0 (empty) to 4 (strong).
  static int passwordStrength(String password) {
    if (password.isEmpty) return 0;
    var score = 0;
    if (password.length >= 8) score++;
    if (_hasLetter.hasMatch(password) && _hasDigit.hasMatch(password)) score++;
    if (_hasUpper.hasMatch(password)) score++;
    if (_hasSymbol.hasMatch(password) || password.length >= 12) score++;
    return score.clamp(1, 4);
  }

  static String strengthLabel(int score) {
    return switch (score) {
      0 => '',
      1 => 'Weak',
      2 => 'Fair',
      3 => 'Good',
      _ => 'Strong',
    };
  }
}
