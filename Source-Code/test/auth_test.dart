import 'package:eligia/app.dart';
import 'package:eligia/services/auth_service.dart';
import 'package:eligia/services/auth_validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AuthValidators', () {
    test('validates email format', () {
      expect(AuthValidators.validateEmail(''), isNotNull);
      expect(AuthValidators.validateEmail('bad-email'), isNotNull);
      expect(AuthValidators.validateEmail('kavya@eligia.app'), isNull);
    });

    test('scores password strength accurately', () {
      expect(AuthValidators.passwordStrength(''), 0);
      expect(AuthValidators.passwordStrength('short'), 1);
      expect(AuthValidators.passwordStrength('password1'), 2);
      expect(AuthValidators.passwordStrength('Password1'), 3);
      expect(AuthValidators.passwordStrength('Password1!@#'), 4);
    });

    test('checks password confirmation match', () {
      expect(AuthValidators.validateConfirmPassword('abc', 'xyz'), isNotNull);
      expect(AuthValidators.validateConfirmPassword('Eligia123', 'Eligia123'), isNull);
    });
  });

  group('AuthService', () {
    test('supports demo login, rejects wrong password, and logs out', () {
      final service = AuthService();

      final bad = service.login(
        email: AuthService.demoEmail,
        password: 'WrongPassword1',
      );
      expect(bad.success, isFalse);
      expect(service.isAuthenticated, isFalse);

      final ok = service.login(
        email: AuthService.demoEmail,
        password: AuthService.demoPassword,
      );
      expect(ok.success, isTrue);
      expect(service.currentUser?.email, AuthService.demoEmail);

      service.logout();
      expect(service.isAuthenticated, isFalse);
    });

    test('registers new user and prevents duplicate email', () {
      final service = AuthService();

      final first = service.register(
        fullName: 'Ananya S',
        email: 'ananya@example.com',
        password: 'Password123',
      );
      expect(first.success, isTrue);
      expect(service.currentUser?.initials, 'AS');

      final duplicate = service.register(
        fullName: 'Ananya Duplicate',
        email: 'ANANYA@example.com',
        password: 'Password123',
      );
      expect(duplicate.success, isFalse);
    });
  });

  testWidgets('Eligia launches on Login and navigates to Register and Home', (
    tester,
  ) async {
    await tester.pumpWidget(const EligiaApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsWidgets);

    // Switch to Register page
    await tester.scrollUntilVisible(
      find.text('Create Account'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);

    // Return to Login and sign in with demo account
    await tester.scrollUntilVisible(
      find.text('Sign In'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Use Demo'));
    await tester.tap(find.text('Use Demo'));
    await tester.pumpAndSettle();

    final signInButton = find.widgetWithText(FilledButton, 'Sign In');
    await tester.ensureVisible(signInButton);
    await tester.tap(signInButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.text('ELIGIBILITY READINESS'), findsOneWidget);
  });
}
