import 'package:eligia/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Eligia renders Home and navigates across bottom tabs', (tester) async {
    await tester.pumpWidget(const EligiaApp(showAuthOnLaunch: false));
    await tester.pumpAndSettle();

    expect(find.text('Eligia'), findsOneWidget);
    expect(find.text('ELIGIBILITY READINESS'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Explore Opportunities'), findsOneWidget);

    await tester.tap(find.text('Checker'));
    await tester.pumpAndSettle();
    expect(find.text('Eligibility Checker'), findsOneWidget);

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Saved & Tracker'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Student Profile'), findsOneWidget);
  });
}
