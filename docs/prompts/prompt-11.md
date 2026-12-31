# Prompt 11 Log

**Date:** 2026-12-31

## User Prompt
> Prompt:11 Develop an AI-powered scholarship assistant that answers students' scholarship-related questions.After each prompt,the prompt should be push and commited to the repo at last after the app creation,totally 40 commits should be the apk

## Deliverables
- Added `ScholarshipAssistantService` (`Source-Code/lib/services/scholarship_assistant_service.dart`) providing context-aware answers on eligibility, closing-soon deadlines, required documents, and profile improvement tips using the student's `UserProfile` and `AutoEligibilityService`.
- Added `AssistantScreen` (`Source-Code/lib/screens/assistant_screen.dart`) with starter prompt chips, chat bubbles, and clickable inline scholarship recommendations.
- Connected `AssistantScreen` to `HomeScreen` via the **Ask Eligia AI** card.
- Added `Source-Code/test/assistant_test.dart`, `docs/prompts/prompt-11.md`, and updated `CHANGELOG.md`.
