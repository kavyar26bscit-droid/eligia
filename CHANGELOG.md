# Changelog

All notable progress for **Eligia** is tracked below toward the 40-commit development milestone (with the final release commit reserved for the verified release APK).

## [0.24.0] — Prompt 24 Saved Scholarships & Favorites (2026-12-31)

### Added
- **Favorites & Saved Filtering:** Added `isFavorite` / `toggleFavorite` in `EligiaState` and upgraded `SavedScreen` with a search bar, `All` / `Favorites` / status filter chips, and star favorite toggles on each bookmarked card.
- **Tests & Docs:** Added `test/saved_screen_test.dart`, `docs/prompts/prompt-24.md`, and updated `CHANGELOG.md`.

## [0.23.0] — Prompt 23 Notifications Center (2026-12-31)

### Added
- **In-App Notifications:** Added `AppNotification`, automatic notification triggers in `EligiaState` for new scholarships and application updates, `NotificationsScreen` with filter chips and **Mark all read**, and a live unread bell badge on `HomeScreen`.
- **Tests & Docs:** Added `test/notifications_test.dart`, `docs/prompts/prompt-23.md`, and updated `README.md` / `CHANGELOG.md`.

## [0.22.0] — Prompt 22 Admin Dashboard (CRUD) (2026-12-31)

### Added
- **Admin Dashboard:** Added `AdminDashboardScreen` with live KPI strip, search filter, modal **Add / Edit Scholarship** editor form, and delete confirmation dialog backed by `EligiaState` CRUD (`addOpportunity`, `updateOpportunity`, `deleteOpportunity`).
- **Navigation:** Added an **Admin Dashboard** shortcut in `AccountSheet`.
- **Tests & Docs:** Added `test/admin_dashboard_test.dart`, `docs/prompts/prompt-22.md`, and updated `README.md` / `CHANGELOG.md`.

## [0.21.0] — Prompt 21 Secure Backend & Database Integration (2026-12-31)

### Added
- **Database Schema & Repository:** Added `EligiaDatabaseSchema` (`student_profiles`, `scholarships`, `applications`, `uploaded_documents` SQL DDL), `EligiaBackendRepository`, and `SecureLocalDatabase` with integrity checksums and encoded backup export.
- **State & UI Integration:** Connected `EligiaState` to `EligiaBackendRepository` and added `showBackendStatusSheet` inside `AccountSheet` for live record counts and one-tap **Sync Database Now**.
- **Tests & Docs:** Added `test/backend_repository_test.dart`, `docs/prompts/prompt-21.md`, and updated `README.md` / `CHANGELOG.md`.

## [0.20.0] — Prompt 20 Multilingual Support (English & Tamil) (2026-12-31)

### Added
- **English & Tamil Localization:** Added `AppLanguage` and `AppStrings` (`lib/l10n/app_strings.dart`), language state in `EligiaState`, a one-tap **தமிழ் / EN** switcher on `HomeScreen`, localized bottom `NavigationBar` labels, and language chips inside `AccountSheet`.
- **Tests & Docs:** Added `test/multilingual_test.dart`, `docs/prompts/prompt-20.md`, and updated `README.md` / `CHANGELOG.md`.

## [0.19.0] — Prompt 19 Nearby Government Service Centres (2026-12-31)

### Added
- **Nearby Service Centres:** Added `ServiceCentreDirectory` and `NearbyCentresScreen` to locate e-Sevai / CSC, Revenue / Tahsildar, and Bank DBT centres near the student's city/state, linked from `GovernmentServicesScreen`.
- **Docs:** Added `docs/prompts/prompt-19.md` and updated `CHANGELOG.md`.

## [0.18.0] — Prompt 18 Secure Document Upload & Vault (2026-12-31)

### Added
- **Document Upload & Vault:** Added `UploadedDocument`, `EligiaState` document management, and `DocumentVaultScreen` for uploading and managing required scholarship documents securely on-device.
- **Docs:** Added `docs/prompts/prompt-18.md` and updated `CHANGELOG.md`.

## [0.17.0] — Prompt 17 Step-by-Step Application Guide (2026-12-31)

### Added
- **Application Guide:** Added `ApplicationGuideScreen` with a 5-step interactive scholarship application walkthrough, progress indicator, and pro tips, linked from `HomeScreen`.
- **Docs:** Added `docs/prompts/prompt-17.md` and updated `CHANGELOG.md`.

## [0.16.0] — Prompt 16 Government Services & Certificates Hub (2026-12-31)

### Added
- **Government Services Screen:** Added `GovernmentServicesScreen` with `All`, `Certificates`, and `Govt. Schemes` tabs covering student certificates and active government schemes, linked from `HomeScreen`.
- **Docs:** Added `docs/prompts/prompt-16.md` and updated `CHANGELOG.md`.

## [0.15.0] — Prompt 15 Deadline Reminder System (2026-12-31)

### Added
- **Deadline Reminder System:** Added `DeadlineReminderService`, per-scholarship reminder toggles in `EligiaState`, a **Deadline Reminders** alert banner on `HomeScreen`, and a **Remind Me / Reminder On** chip in `showOpportunityDetailSheet`.
- **Docs:** Added `docs/prompts/prompt-15.md` and updated `CHANGELOG.md`.

## [0.14.0] — Prompt 14 Application Progress Tracker (2026-12-31)

### Added
- **Application Progress Tracker:** Updated `ApplicationStatus`, `ApplicationStatusBadge`, `EligiaState`, and `SavedScreen` to track `Pending`, `Submitted`, `Approved`, and `Rejected` statuses with a 4-column summary strip.
- **Docs:** Added `docs/prompts/prompt-14.md` and updated `CHANGELOG.md`.

## [0.13.0] — Prompt 13 Eligibility Percentage Indicator (2026-12-31)

### Added
- **Eligibility Percentage Indicator:** Added a color-coded linear match percentage bar and `X% match` label to `OpportunityCard`, complementing the circular `ScoreRing` in `DashboardScreen` and `OpportunityDetailSheet`.
- **Docs:** Added `docs/prompts/prompt-13.md` and updated `CHANGELOG.md`.

## [0.12.0] — Prompt 12 Per-Scholarship Document Checklist (2026-12-31)

### Added
- **Per-Scholarship Document Checklist:** Added interactive document readiness tracking per scholarship in `EligiaState` and `showOpportunityDetailSheet` with a live `X / Y ready` progress bar and checkboxes.
- **Docs:** Added `docs/prompts/prompt-12.md` and updated `CHANGELOG.md`.

## [0.11.0] — Prompt 11 AI Scholarship Assistant (2026-12-31)

### Added
- **Scholarship Assistant Service & UI:** Added `ScholarshipAssistantService` and `AssistantScreen` (**Ask Eligia AI**) with starter prompt chips, conversational replies, and clickable inline scholarship cards.
- **Tests & Docs:** Added `test/assistant_test.dart`, `docs/prompts/prompt-11.md`, and updated `CHANGELOG.md`.

## [0.10.0] — Prompt 10 Multi-Criteria Scholarship Filters (2026-12-31)

### Added
- **Income Filter:** Extended `ScholarshipSearchService` and `ExploreScreen` with an **All Incomes** filter chip (`Up to ₹4 Lakh`, `Up to ₹6 Lakh`, `Up to ₹10 Lakh`, `No Income Cap`) alongside category, qualification, and location filters.
- **Tests & Docs:** Updated `test/search_test.dart`, added `docs/prompts/prompt-10.md`, and updated `CHANGELOG.md`.

## [0.9.0] — Prompt 9 Scholarship Details & Application Links (2026-12-31)

### Added
- **Application Link Card:** Added an **Application Link** section with portal name, URL, and one-tap clipboard copy inside `showOpportunityDetailSheet` alongside benefits, eligibility criteria, deadlines, and required documents.
- **Docs:** Added `docs/prompts/prompt-09.md` and updated `CHANGELOG.md`.

## [0.8.0] — Prompt 8 Scholarship Recommendation System (2026-12-31)

### Added
- **Home Suggested Scholarships:** Added a **Suggested Scholarships** section on `HomeScreen` powered by `RecommendationEngine`, displaying match percentage badges, personalized reason summaries, and direct navigation to `DashboardScreen` or `showOpportunityDetailSheet`.
- **Docs:** Added `docs/prompts/prompt-08.md` and updated `CHANGELOG.md`.

## [0.7.0] — Prompt 7 Automatic Eligibility Checker (2026-12-31)

**Commit progress:** 40 / 40 commits (ready for commit **#41** release APK)

### Added
- **Automatic Eligibility Service:** `AutoEligibilityService` evaluates the student's saved `UserProfile` across all opportunities and buckets results into `eligible`, `likely`, and `review` tiers.
- **Upgraded Checker Screen:** `CheckerScreen` displays automatic profile-synced matches (`Eligible Now`, `Eligible For You` cards) alongside the interactive **What-If Simulator**.
- **Tests & Docs:** Added `test/auto_eligibility_test.dart`, `docs/prompts/prompt-07.md`, and finalized `README.md` / `CHANGELOG.md` at **40 / 40 commits**.

## [0.6.0] — Prompt 6 Scholarship Search Feature (2026-12-31)

**Commit progress:** 35 / 40 commits (3 baseline + 7 Prompt 1 + 5 Prompt 2 + 5 Prompt 3 + 5 Prompt 4 + 5 Prompt 5 + 5 Prompt 6 commits)

### Added
- **Scholarship Search Service:** `ScholarshipSearchService` filtering opportunities by scholarship name/keyword, state/region, education level, category, and eligibility status.
- **Explore Screen Filters:** Added **State / Region** picker chip (`All States` + Indian states) and **Education Level** filter chips (`All Levels` through `Professional`) plus one-tap **Clear all**.
- **Tests & Docs:** Added `test/search_test.dart`, `docs/prompts/prompt-06.md`, and updated `README.md` / `CHANGELOG.md`.

## [0.5.0] — Prompt 5 Scholarships & Recommendations Dashboard (2026-12-31)

**Commit progress:** 30 / 40 commits (3 baseline + 7 Prompt 1 + 5 Prompt 2 + 5 Prompt 3 + 5 Prompt 4 + 5 Prompt 5 commits)

### Added
- **Recommendation Engine:** `RecommendationEngine` ranks opportunities for the current `UserProfile` and generates human-readable match reasons (education, income, focus overlap, deadline urgency).
- **Dashboard Screen:** `DashboardScreen` featuring a KPI summary strip (Available, Eligible, Avg Score), **Personalized Recommendations** cards with `ScoreRing` and reason pills, and **Available Scholarships & Programs** with `All` / `Eligible Only` / `Closing Soon` filters.
- **Home Integration:** Added a **Scholarships Dashboard** card on `HomeScreen` that pushes `DashboardScreen`.
- **Tests & Docs:** Added `test/dashboard_test.dart`, `docs/prompts/prompt-05.md`, and updated `README.md` / `CHANGELOG.md`.

## [0.4.0] — Prompt 4 Student Profile Page (2026-12-31)

**Commit progress:** 25 / 40 commits (3 baseline + 7 Prompt 1 + 5 Prompt 2 + 5 Prompt 3 + 5 Prompt 4 commits)

### Added
- **Expanded `UserProfile` & Presets:** Added `institution`, `course`, `yearOfStudy`, `city`, `district`, `postalCode`, `firstName`, `initials`, `formattedLocation`, and `completionPercent`, plus `ProfileOptions` (states, years of study, income presets).
- **Student Profile Screen & Widgets:** Added `StudentProfileScreen`, `ProfileHeroCard` (with live completeness progress bar), `ProfileSectionCard`, and `ProfileDropdownField` covering **Personal** (name, age stepper), **Education** (level, institution, course, year, percentage slider), **Income** (INR input + preset chips), and **Location** (state, city, district, 6-digit PIN).
- **Navigation Integration:** Added a 5th `Profile` tab to the bottom `NavigationBar`, updated `HomeScreen` hero subtitle to display location, and added an `Edit Student Profile` shortcut inside the Account sheet.
- **Tests & Docs:** Added `test/profile_screen_test.dart`, updated `test/widget_test.dart`, added `docs/prompts/prompt-04.md`, and updated `README.md` / `CHANGELOG.md`.

## [0.3.0] — Prompt 3 User Registration & Login (2026-12-31)

**Commit progress:** 20 / 40 commits (3 baseline + 7 Prompt 1 + 5 Prompt 2 + 5 Prompt 3 commits)

### Added
- **Auth Model & Validators:** `AuthUser`, `AuthResult`, `AuthValidators` (name, email, password complexity, confirm password, and 4-level strength scorer).
- **Local Auth Service:** `AuthService` with pure-Dart salted iterative hashing (no plaintext passwords stored), duplicate-email detection, password reset simulation, and seeded demo account (`kavya@eligia.app` / `Eligia123`).
- **Modern Auth Screens:** `LoginScreen` (show/hide password, Use Demo chip, Forgot Password dialog, Continue as Guest) and `RegisterScreen` (live 4-segment `PasswordStrengthBar`, confirm password, terms checkbox).
- **App Integration:** `EligiaApp` launches into authentication by default (`showAuthOnLaunch: true`), updates profile name upon sign-in/registration, and exposes an Account sheet via the Home AppBar avatar with Sign Out.
- **Tests & Docs:** Added `test/auth_test.dart`, updated existing widget tests for `showAuthOnLaunch: false`, added `docs/prompts/prompt-03.md`, and updated `README.md` / `CHANGELOG.md`.

## [0.2.0] — Prompt 2 Home Screen Redesign (2026-12-31)

**Commit progress:** 15 / 40 commits (3 baseline + 7 Prompt 1 + 5 Prompt 2 commits)

### Added
- **Home Section Models & Data:** `ScholarshipCategoryItem`, `GovernmentServiceItem`, `QuickAccessItem`, and `HomeSectionsData` with 6 scholarship categories, 6 essential government services, 4 quick-access shortcuts, and a starter document checklist.
- **Quick-Access Strip:** Interactive 4-tile shortcut grid (`Check Match`, `Saved List`, `Doc Vault`, `Deadlines`).
- **Scholarship Categories Grid:** Vibrant 2-column tinted category cards with live opportunity counts and one-tap filtered routing to `Explore`.
- **Government Services Carousel & Detail Sheets:** Service cards (`Income Certificate`, `First-Graduate Cert`, `Bonafide Certificate`, `Bank DBT Linking`, `e-KYC Verification`, `Grievance Redressal`) opening step-by-step application guides with turnaround times, fees, and required documents.
- **Document Vault Checklist Sheet:** Interactive modal checklist tracking readiness across 8 essential documents.
- **Live Explore Routing:** Added `filterRequestId` and `initialQuery` support to `ExploreScreen` and `EligiaApp`.
- **Tests & Docs:** Added `home_sections_test.dart`, `docs/prompts/prompt-02.md`, and updated `README.md` / `CHANGELOG.md`.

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
