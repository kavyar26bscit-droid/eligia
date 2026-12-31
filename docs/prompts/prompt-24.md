# Prompt 24 Log

**Date:** 2026-12-31

## User Prompt
> Prompt:24 Create a saved scholarships selection where students can bookmark thier favorite oppourtunities.After each prompt ,the prompt should be push and commited to the repo at last after the app creation,totally 40 commits should be there 41th commit should be the apk

## Deliverables
- Added favorite bookmark state (`isFavorite`, `toggleFavorite`) in `EligiaState` (`Source-Code/lib/state/eligia_state.dart`) that automatically saves favorited opportunities.
- Upgraded `SavedScreen` (`Source-Code/lib/screens/saved_screen.dart`) with a search bar, filter chips (`All`, `Favorites`, `Pending`, `Submitted`, `Approved`, `Rejected`), empty-filter recovery state, and a **Favorite / Favorited** star action on each card.
- Added unit & widget tests in `Source-Code/test/saved_screen_test.dart`, `docs/prompts/prompt-24.md`, and updated `CHANGELOG.md`.
