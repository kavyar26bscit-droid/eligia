import 'package:eligia/app.dart';
import 'package:eligia/data/sample_opportunities.dart';
import 'package:eligia/models/user_profile.dart';
import 'package:eligia/services/auto_eligibility_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AutoEligibilityService buckets opportunities by eligibility tier', () {
    const profile = UserProfile();
    final catalog = buildSampleOpportunities();

    final report = AutoEligibilityService.run(
      profile: profile,
      opportunities: catalog,
    );

    expect(report.totalCount, catalog.length);
    expect(report.eligible, isNotEmpty);
    expect(report.averageScore, inInclusiveRange(0, 100));
  });

  testWidgets('CheckerScreen displays automatic profile-based results', (
    tester,
  ) async {
    await tester.pumpWidget(const EligiaApp(showAuthOnLaunch: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Checker'));
    await tester.pumpAndSettle();

    expect(find.text('Eligibility Checker'), findsOneWidget);
    expect(find.textContaining('Eligible Now'), findsOneWidget);
    expect(find.text('Eligible For You'), findsOneWidget);
  });
}
