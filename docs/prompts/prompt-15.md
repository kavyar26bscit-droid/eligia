# Prompt 15 Log

**Date:** 2026-12-31

## User Prompt
> Prompt:15 Create a deadline remainder system that alerts students before scholarship application deadlines.After each prompt,the prompt should be push and commited to the repo at last after the app creation ,totally 40 commit should be there 41th commit should be apk

## Deliverables
- Added `DeadlineReminderService` (`Source-Code/lib/services/deadline_reminder_service.dart`) to evaluate upcoming scholarship deadlines and generate urgency-sorted `DeadlineAlert` items.
- Added per-scholarship reminder toggles (`hasReminder`, `toggleReminder`) to `EligiaState` (`Source-Code/lib/state/eligia_state.dart`).
- Added a **Deadline Reminders** alert banner on `HomeScreen` (`Source-Code/lib/screens/home_screen.dart`) and a **Remind Me / Reminder On** chip inside `showOpportunityDetailSheet` (`Source-Code/lib/screens/opportunity_detail_sheet.dart`).
- Added `docs/prompts/prompt-15.md` and updated `CHANGELOG.md`.
