import 'dart:convert';

import '../models/auth_user.dart';

class _StoredCredential {
  const _StoredCredential({
    required this.user,
    required this.salt,
    required this.passwordHash,
  });

  final AuthUser user;
  final String salt;
  final String passwordHash;
}

/// Offline-first local email/password authentication service.
///
/// Stores salted password hashes in memory rather than plaintext passwords.
/// Swap this implementation for a remote provider (e.g., Firebase/Supabase)
/// when deploying to production.
class AuthService {
  AuthService() {
    _seedDemoAccount();
  }

  static const String demoEmail = 'kavya@eligia.app';
  static const String demoPassword = 'Eligia123';

  final Map<String, _StoredCredential> _accounts = {};
  AuthUser? _currentUser;

  AuthUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  void _seedDemoAccount() {
    final normalized = demoEmail.toLowerCase();
    final salt = _buildSalt(normalized);
    _accounts[normalized] = _StoredCredential(
      user: AuthUser(
        id: 'demo-user-01',
        fullName: 'Kavya R',
        email: normalized,
        createdAt: DateTime(2026, 12, 31),
      ),
      salt: salt,
      passwordHash: _hashPassword(demoPassword, salt),
    );
  }

  AuthResult register({
    required String fullName,
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    final trimmedName = fullName.trim();

    if (_accounts.containsKey(normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email already exists. Try signing in.',
      );
    }

    final salt = _buildSalt(normalizedEmail);
    final user = AuthUser(
      id: 'user-${_accounts.length + 1}',
      fullName: trimmedName,
      email: normalizedEmail,
      createdAt: DateTime.now(),
    );

    _accounts[normalizedEmail] = _StoredCredential(
      user: user,
      salt: salt,
      passwordHash: _hashPassword(password, salt),
    );
    _currentUser = user;

    return AuthResult(
      success: true,
      message: 'Welcome to Eligia, ${user.fullName}!',
      user: user,
    );
  }

  AuthResult login({
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    final record = _accounts[normalizedEmail];

    if (record == null) {
      return const AuthResult(
        success: false,
        message: 'No account found for that email address.',
      );
    }

    final candidateHash = _hashPassword(password, record.salt);
    if (candidateHash != record.passwordHash) {
      return const AuthResult(
        success: false,
        message: 'Incorrect password. Please try again.',
      );
    }

    _currentUser = record.user;
    return AuthResult(
      success: true,
      message: 'Signed in as ${record.user.fullName}.',
      user: record.user,
    );
  }

  AuthResult requestPasswordReset(String email) {
    final normalizedEmail = email.trim().toLowerCase();
    if (!_accounts.containsKey(normalizedEmail)) {
      return const AuthResult(
        success: false,
        message: 'No local account matches that email address.',
      );
    }
    return const AuthResult(
      success: true,
      message:
          'Password reset link simulated for local demo mode. '
          'Use your current password or register a new account.',
    );
  }

  void logout() {
    _currentUser = null;
  }

  static String _buildSalt(String email) => 'eligia-salt::$email';

  /// Pure-Dart iterative mixing hash (no external crypto dependency).
  static String _hashPassword(String password, String salt) {
    final bytes = utf8.encode('$salt::$password');
    var h1 = 0x811c9dc5;
    var h2 = 0x9e3779b9;
    for (var round = 0; round < 64; round++) {
      for (final b in bytes) {
        h1 = ((h1 ^ (b + round)) * 0x01000193) & 0xffffffff;
        h2 = ((h2 + h1 + (b << (round % 5))) ^ (h1 >> 7)) & 0xffffffff;
      }
    }
    return '${h1.toRadixString(16).padLeft(8, '0')}'
        '${h2.toRadixString(16).padLeft(8, '0')}';
  }
}
