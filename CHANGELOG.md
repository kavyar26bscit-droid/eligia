# Changelog

All notable progress for **Eligia** is tracked below toward the 40-commit development milestone (with commit **#41** reserved for the final verified release APK).

## [0.1.0] — Prompt 1 Foundation (2026-12-31)

**Commit progress:** 10 / 40 commits (3 baseline + 7 Prompt 1 commits)

### Added
- **Project Setup & Planning:** `.gitignore`, `IMPLEMENTATION_PLAN.md`, `docs/prompts/prompt-01.md`, `apk/README.md`, `assets/README.md`.
- **Flutter Android Scaffold (`Source-Code/`):** `pubspec.yaml`, `analysis_options.yaml`, Kotlin DSL Gradle files, `AndroidManifest.xml`, `MainActivity.kt` (`com.eligia.app`), and mipmap launcher icons.
- **Material 3 Design System:** `EligiaColors` and `EligiaTheme` supporting light, dark, and system themes with Royal Indigo, Emerald, and Amber accents.
- **Domain & Eligibility Engine:** `Opportunity`, `EligibilityCriteria`, `UserProfile`, `EligibilityResult`, `EligibilityEngine`, 12 curated sample opportunities, and `EligiaState` (`ChangeNotifier`).
- **Modern UI Screens & Widgets:** `ScoreRing`, `MatchTierBadge`, `ApplicationStatusBadge`, `OpportunityCard`, `HomeScreen`, `ExploreScreen`, `CheckerScreen`, `SavedScreen`, `showOpportunityDetailSheet`, `EligiaApp`, and `main.dart`.
- **Tests:** Unit tests for `EligibilityEngine` and navigation smoke test for `EligiaApp`.
- **CI/CD & Documentation:** GitHub Actions workflow `.github/workflows/build-apk.yml` to analyze, test, and build the release APK artifact, plus updated `README.md` and `CHANGELOG.md`.
