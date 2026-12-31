import 'package:flutter/material.dart';

import '../models/app_notification.dart';
import '../state/eligia_state.dart';
import 'opportunity_detail_sheet.dart';

enum _NotificationFilter {
  all('All'),
  unread('Unread'),
  newScholarships('New Scholarships'),
  applications('Applications');

  const _NotificationFilter(this.label);

  final String label;
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    required this.state,
  });

  final EligiaState state;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  _NotificationFilter _filter = _NotificationFilter.all;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final all = widget.state.notifications;
        final items = all.where((n) {
          return switch (_filter) {
            _NotificationFilter.all => true,
            _NotificationFilter.unread => !n.isRead,
            _NotificationFilter.newScholarships =>
              n.type == NotificationType.newScholarship,
            _NotificationFilter.applications =>
              n.type == NotificationType.applicationUpdate,
          };
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Notifications'),
            actions: [
              if (widget.state.unreadNotificationCount > 0)
                TextButton(
                  onPressed: widget.state.markAllNotificationsRead,
                  child: const Text('Mark all read'),
                ),
            ],
          ),
          body: Column(
            children: [
              SizedBox(
                height: 46,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  itemCount: _NotificationFilter.values.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final f = _NotificationFilter.values[index];
                    return ChoiceChip(
                      selected: _filter == f,
                      label: Text(f.label),
                      onSelected: (_) => setState(() => _filter = f),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.notifications_none_rounded,
                                size: 48,
                                color: scheme.onSurfaceVariant,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No notifications here',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'New scholarships and application updates will appear here.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final notif = items[index];
                          final (IconData icon, Color bg, Color fg) =
                              switch (notif.type) {
                            NotificationType.newScholarship => (
                                Icons.school_rounded,
                                scheme.secondaryContainer,
                                scheme.onSecondaryContainer,
                              ),
                            NotificationType.applicationUpdate => (
                                Icons.track_changes_rounded,
                                scheme.primaryContainer,
                                scheme.onPrimaryContainer,
                              ),
                            NotificationType.deadlineReminder => (
                                Icons.schedule_rounded,
                                scheme.tertiaryContainer,
                                scheme.onTertiaryContainer,
                              ),
                            NotificationType.system => (
                                Icons.info_outline_rounded,
                                scheme.surfaceContainerHighest,
                                scheme.onSurfaceVariant,
                              ),
                          };

                          return Card(
                            clipBehavior: Clip.antiAlias,
                            color: notif.isRead
                                ? scheme.surface
                                : scheme.primaryContainer.withValues(alpha: 0.25),
                            child: ListTile(
                              onTap: () {
                                widget.state.markNotificationRead(notif.id);
                                if (notif.opportunityId != null) {
                                  final opp = widget.state.opportunities
                                      .where((o) => o.id == notif.opportunityId)
                                      .firstOrNull;
                                  if (opp != null) {
                                    showOpportunityDetailSheet(
                                      context,
                                      opportunity: opp,
                                      state: widget.state,
                                    );
                                  }
                                }
                              },
                              leading: CircleAvatar(
                                backgroundColor: bg,
                                child: Icon(icon, size: 19, color: fg),
                              ),
                              title: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      notif.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: notif.isRead
                                            ? FontWeight.w600
                                            : FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  if (!notif.isRead)
                                    Container(
                                      width: 8,
                                      height: 8,
                                      margin: const EdgeInsets.only(left: 6),
                                      decoration: BoxDecoration(
                                        color: scheme.primary,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ],
                              ),
                              subtitle: Text(
                                notif.message,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
