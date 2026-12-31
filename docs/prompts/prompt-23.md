# Prompt 23 Log

**Date:** 2026-12-31

## User Prompt
> Prompt:23 Add notifications to inform students about new scholarships and application updates.After each prompt,the prompt should be push and commited to the repo at last after the app creation totally 40 commits should be there 41th should be the apk

## Deliverables
- Added `AppNotification` and `NotificationType` (`Source-Code/lib/models/app_notification.dart`).
- Added live notification center state in `EligiaState` (`notifications`, `unreadNotificationCount`, `markNotificationRead`, `markAllNotificationsRead`, `clearNotifications`) with automatic alerts emitted on new scholarships (`addOpportunity`) and application status updates (`setApplicationStatus`).
- Built `NotificationsScreen` (`Source-Code/lib/screens/notifications_screen.dart`) with filter chips (`All`, `Unread`, `New Scholarships`, `Applications`), **Mark all read**, and tap-to-open scholarship detail sheet.
- Added a notification bell icon with live unread badge to `HomeScreen`'s `SliverAppBar`.
- Added unit & widget tests in `Source-Code/test/notifications_test.dart`, `docs/prompts/prompt-23.md`, and updated `README.md` / `CHANGELOG.md`.
