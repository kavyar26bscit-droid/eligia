import 'package:eligia/app.dart';
import 'package:eligia/data/sample_opportunities.dart';
import 'package:eligia/models/user_profile.dart';
import 'package:eligia/services/recommendation_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('RecommendationEngine returns ranked recommendations with reasons', () {
    const profile = UserProfile();
    final catalog = buildSampleOpportunities();

    final recs = RecommendationEngine.recommend(
      profile: profile,
      opportunities: catalog,
      limit: 4,
    );

    expect(recs.length, 4);
    expect(recs.first.result.score, greaterThanOrEqualTo(recs.last.result.score));
    expect(recs.first.reasons, isNotEmpty);
  });

  testWidgets('Home opens Scholarships Dashboard with recommendations', (
    tester,
  ) async {
    await tester.pumpWidget(const EligiaApp(showAuthOnLaunch: false));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Scholarships Dashboard'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Scholarships Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Personalized Recommendations'), findsOneWidget);
    expect(find.text('Available Scholarships & Programs'), findsOneWidget);
  });
}
