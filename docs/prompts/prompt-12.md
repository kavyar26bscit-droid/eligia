# Prompt 12 Log

**Date:** 2026-12-31

## User Prompt
> Prompt:12 Add a document checklist that tells students which documents are required for each scholarship.After each prompt,the prompt should be push and commited to the repo at last after the app creation,totally 40 commits should be there 41th commit should be the apk

## Deliverables
- Added per-scholarship document checklist tracking (`isDocumentChecked`, `checkedDocumentCount`, `toggleDocumentChecked`) to `EligiaState` (`Source-Code/lib/state/eligia_state.dart`).
- Upgraded the **Required Documents** section in `showOpportunityDetailSheet` (`Source-Code/lib/screens/opportunity_detail_sheet.dart`) with interactive checkboxes and a live `X / Y ready` progress bar for each scholarship.
- Added `docs/prompts/prompt-12.md` and updated `CHANGELOG.md`.
