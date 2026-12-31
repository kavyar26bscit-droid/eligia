# Prompt 10 Log

**Date:** 2026-12-31

## User Prompt
> Prompt:10 Add filters to find scholarships based on category,income,qualification,and location.After each prompt,the prompt should be push and commited to the repo at last after the app creation,totally 40 commits should be there 41th commit should be the apk

## Deliverables
- Extended `ScholarshipSearchService` (`Source-Code/lib/services/scholarship_search_service.dart`) with `maxIncomeCap` and `noIncomeCapOnly` filtering alongside category, qualification (`EducationLevel`), and location (`state`).
- Added an **Income** filter chip (`All Incomes`, `Up to ₹4 Lakh`, `Up to ₹6 Lakh`, `Up to ₹10 Lakh`, `No Income Cap`) to `ExploreScreen` (`Source-Code/lib/screens/explore_screen.dart`).
- Added income filter unit tests in `Source-Code/test/search_test.dart`, `docs/prompts/prompt-10.md`, and updated `CHANGELOG.md`.
