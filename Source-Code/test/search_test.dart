import 'package:eligia/app.dart';
import 'package:eligia/data/sample_opportunities.dart';
import 'package:eligia/models/opportunity.dart';
import 'package:eligia/services/scholarship_search_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final catalog = buildSampleOpportunities();

  group('ScholarshipSearchService', () {
    test('filters by scholarship name', () {
      final results = ScholarshipSearchService.search(
        opportunities: catalog,
        query: 'National Merit',
      );
      expect(results.length, 1);
      expect(results.first.id, 'merit-bright-2027');
    });

    test('filters by education level', () {
      final results = ScholarshipSearchService.search(
        opportunities: catalog,
        educationLevel: EducationLevel.doctorate,
      );
      expect(results, isNotEmpty);
      for (final opp in results) {
        expect(
          opp.criteria.allowedEducation,
          contains(EducationLevel.doctorate),
        );
      }
    });

    test('filters by state/region', () {
      final results = ScholarshipSearchService.search(
        opportunities: catalog,
        state: 'Tamil Nadu',
      );
      expect(results, isNotEmpty);
    });

    test('filters by income cap and no-income-cap', () {
      final noCap = ScholarshipSearchService.search(
        opportunities: catalog,
        noIncomeCapOnly: true,
      );
      expect(noCap, isNotEmpty);
      for (final opp in noCap) {
        expect(opp.criteria.maxAnnualIncome, isNull);
      }
    });
  });

  testWidgets('ExploreScreen searches by name and education level', (
    tester,
  ) async {
    await tester.pumpWidget(const EligiaApp(showAuthOnLaunch: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('All States'), findsOneWidget);
    expect(find.text('All Levels'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'National Merit');
    await tester.pumpAndSettle();

    expect(find.text('1 opportunity found'), findsOneWidget);
    expect(find.text('National Merit Scholars Program'), findsOneWidget);
  });
}
