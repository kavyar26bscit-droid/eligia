# Prompt 14 Log

**Date:** 2026-12-31

## User Prompt
> Prompt:14 Add an application progress tracker showing pending,submitted,approved,and rejected statuses.After each prompt,the prompt should be push and commited to the repo at last after the app creation,totally 40 commits should be there 41th commit should be apk

## Deliverables
- Updated `ApplicationStatus` (`Source-Code/lib/models/opportunity.dart`) to represent `pending`, `submitted`, `approved`, and `rejected` statuses.
- Updated `ApplicationStatusBadge` (`Source-Code/lib/widgets/status_badge.dart`), `EligiaState` (`Source-Code/lib/state/eligia_state.dart`), and `SavedScreen` (`Source-Code/lib/screens/saved_screen.dart`) with a 4-column status summary strip (`Pending`, `Submitted`, `Approved`, `Rejected`) and status cycling.
- Added `docs/prompts/prompt-14.md` and updated `CHANGELOG.md`.
