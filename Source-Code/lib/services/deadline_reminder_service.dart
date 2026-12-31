import '../models/opportunity.dart';

enum ReminderUrgency {
  critical('Due Soon'),
  upcoming('Upcoming'),
  normal('Scheduled');

  const ReminderUrgency(this.label);

  final String label;
}

class DeadlineAlert {
  const DeadlineAlert({
    required this.opportunity,
    required this.daysLeft,
    required this.urgency,
    required this.message,
  });

  final Opportunity opportunity;
  final int daysLeft;
  final ReminderUrgency urgency;
  final String message;
}

/// Evaluates upcoming scholarship deadlines and generates reminder alerts.
class DeadlineReminderService {
  const DeadlineReminderService._();

  static List<DeadlineAlert> getAlerts({
    required List<Opportunity> opportunities,
    int withinDays = 21,
  }) {
    final alerts = <DeadlineAlert>[];

    for (final opp in opportunities) {
      final days = opp.daysRemaining;
      if (days < 0 || days > withinDays) continue;

      final urgency = days <= 3
          ? ReminderUrgency.critical
          : days <= 10
              ? ReminderUrgency.upcoming
              : ReminderUrgency.normal;

      final message = days == 0
          ? '${opp.title} closes today!'
          : days == 1
              ? '${opp.title} closes tomorrow!'
              : '${opp.title} closes in $days days';

      alerts.add(
        DeadlineAlert(
          opportunity: opp,
          daysLeft: days,
          urgency: urgency,
          message: message,
        ),
      );
    }

    alerts.sort((a, b) => a.daysLeft.compareTo(b.daysLeft));
    return alerts;
  }
}
