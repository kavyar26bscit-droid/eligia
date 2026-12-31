import 'package:eligia/models/opportunity.dart';
import 'package:eligia/screens/admin_dashboard_screen.dart';
import 'package:eligia/state/eligia_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('EligiaState supports add, update, and delete scholarship CRUD', () {
    final state = EligiaState();
    final initialCount = state.opportunities.length;

    final added = Opportunity(
      id: 'crud-test-1',
      title: 'Admin Test Scholarship',
      provider: 'Test Org',
      category: OpportunityCategory.scholarship,
      benefitHighlight: '₹1,00,000',
      summary: 'Created in test.',
      deadline: DateTime.now().add(const Duration(days: 20)),
      criteria: const EligibilityCriteria(
        allowedEducation: [EducationLevel.undergraduate],
      ),
      documents: const ['ID'],
      tags: const ['STEM'],
      applyUrlLabel: 'Portal',
    );

    state.addOpportunity(added);
    expect(state.opportunities.length, initialCount + 1);
    expect(state.opportunities.first.id, 'crud-test-1');

    final updated = Opportunity(
      id: added.id,
      title: 'Admin Updated Scholarship',
      provider: added.provider,
      category: added.category,
      benefitHighlight: '₹1,25,000',
      summary: added.summary,
      deadline: added.deadline,
      criteria: added.criteria,
      documents: added.documents,
      tags: added.tags,
      applyUrlLabel: added.applyUrlLabel,
    );
    state.updateOpportunity(updated);
    expect(state.opportunities.first.title, 'Admin Updated Scholarship');

    state.deleteOpportunity('crud-test-1');
    expect(state.opportunities.length, initialCount);
  });

  testWidgets('AdminDashboardScreen renders scholarships and opens Add form', (
    tester,
  ) async {
    final state = EligiaState();
    await tester.pumpWidget(
      MaterialApp(
        home: AdminDashboardScreen(state: state),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Admin Dashboard'), findsOneWidget);
    expect(find.text('Add Scholarship'), findsOneWidget);

    await tester.tap(find.text('Add Scholarship'));
    await tester.pumpAndSettle();

    expect(find.text('Scholarship Title'), findsOneWidget);
    expect(find.text('Provider / Organization'), findsOneWidget);
  });
}
