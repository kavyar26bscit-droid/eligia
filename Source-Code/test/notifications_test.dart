import 'package:eligia/models/opportunity.dart';
import 'package:eligia/screens/notifications_screen.dart';
import 'package:eligia/state/eligia_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('EligiaState generates notifications for new scholarships and status updates', () {
    final state = EligiaState();
    final initialUnread = state.unreadNotificationCount;

    state.addOpportunity(
      Opportunity(
        id: 'notif-test-1',
        title: 'Fresh Merit Award',
        provider: 'Foundation',
        category: OpportunityCategory.scholarship,
        benefitHighlight: '₹50,000',
        summary: 'New scholarship alert test.',
        deadline: DateTime.now().add(const Duration(days: 15)),
        criteria: const EligibilityCriteria(
          allowedEducation: [EducationLevel.undergraduate],
        ),
        documents: const ['ID'],
        tags: const ['Merit'],
        applyUrlLabel: 'Portal',
      ),
    );
    expect(state.unreadNotificationCount, initialUnread + 1);
    expect(state.notifications.first.title, contains('Fresh Merit Award'));

    state.setApplicationStatus('notif-test-1', ApplicationStatus.approved);
    expect(state.unreadNotificationCount, initialUnread + 2);
    expect(state.notifications.first.title, contains('Approved'));

    state.markAllNotificationsRead();
    expect(state.unreadNotificationCount, 0);
  });

  testWidgets('NotificationsScreen lists alerts and marks all as read', (
    tester,
  ) async {
    final state = EligiaState();
    await tester.pumpWidget(
      MaterialApp(
        home: NotificationsScreen(state: state),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(state.unreadNotificationCount, 0);
  });
}
