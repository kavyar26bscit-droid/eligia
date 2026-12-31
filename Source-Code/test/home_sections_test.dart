import 'package:eligia/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home displays quick access, scholarship categories, and govt services', (
    tester,
  ) async {
    await tester.pumpWidget(const EligiaApp(showAuthOnLaunch: false));
    await tester.pumpAndSettle();

    // Quick Access section
    expect(find.text('Quick Access'), findsOneWidget);
    expect(find.text('Check Match'), findsOneWidget);
    expect(find.text('Doc Vault'), findsOneWidget);

    // Scroll to Scholarship Categories
    await tester.scrollUntilVisible(
      find.text('Scholarship Categories'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Scholarship Categories'), findsOneWidget);
    expect(find.text('Merit Awards'), findsOneWidget);
    expect(find.text('Need-Based Aid'), findsOneWidget);

    // Scroll to Government Services and open a service detail sheet
    await tester.scrollUntilVisible(
      find.text('Government Services'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Government Services'), findsOneWidget);
    expect(find.text('Income Certificate'), findsOneWidget);

    await tester.tap(find.text('Income Certificate'));
    await tester.pumpAndSettle();
    expect(find.text('How to Apply'), findsOneWidget);
    expect(find.text('Documents Needed'), findsOneWidget);
  });

  testWidgets('Doc Vault quick-access opens interactive checklist sheet', (
    tester,
  ) async {
    await tester.pumpWidget(const EligiaApp(showAuthOnLaunch: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Doc Vault'));
    await tester.pumpAndSettle();

    expect(find.text('Document Vault Checklist'), findsOneWidget);
    expect(find.text('2 of 8 essential documents ready'), findsOneWidget);
  });
}
