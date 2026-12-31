enum NotificationType {
  newScholarship('New Scholarship'),
  applicationUpdate('Application Update'),
  deadlineReminder('Deadline Reminder'),
  system('System');

  const NotificationType(this.label);

  final String label;
}

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.createdAt,
    this.opportunityId,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime createdAt;
  final String? opportunityId;
  final bool isRead;

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      title: title,
      message: message,
      type: type,
      createdAt: createdAt,
      opportunityId: opportunityId,
      isRead: isRead ?? this.isRead,
    );
  }
}
