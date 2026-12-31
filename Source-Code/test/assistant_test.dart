import 'package:eligia/app.dart';
import 'package:eligia/data/sample_opportunities.dart';
import 'package:eligia/models/user_profile.dart';
import 'package:eligia/services/scholarship_assistant_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final catalog = buildSampleOpportunities();
  const profile = UserProfile();

  test('ScholarshipAssistantService answers qualification and deadline queries', () {
    final qualReply = ScholarshipAssistantService.respond(
      question: 'What scholarships do I qualify for?',
      profile: profile,
      opportunities: catalog,
    );
    expect(qualReply.text, contains('qualify'));
    expect(qualReply.suggestedOpportunities, isNotEmpty);

    final deadlineReply = ScholarshipAssistantService.respond(
      question: 'Which deadlines are closing soon?',
      profile: profile,
      opportunities: catalog,
    );
    expect(deadlineReply.text, contains('closing'));
  });

  testWidgets('Home opens Ask Eligia AI Assistant and responds to starter prompt', (
    tester,
  ) async {
    await tester.pumpWidget(const EligiaApp(showAuthOnLaunch: false));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Ask Eligia AI'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Ask Eligia AI'));
    await tester.pumpAndSettle();

    expect(find.text('Eligia AI Assistant'), findsOneWidget);

    await tester.tap(find.text('What documents do I need?'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Aadhaar / Government Photo ID'), findsOneWidget);
  });
}
