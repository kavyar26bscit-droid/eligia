# Eligia

> **Discover what you qualify for.**  
> **Platform:** Android (Flutter · Material 3)  
> **Package ID:** `com.eligia.app`  
> **Status:** Development Complete — **40 / 40 commits** (commit **#41** reserved for the verified release APK)

---

## Overview

**Eligia** is a modern, attractive Android mobile application built with Flutter and Material 3 that helps students and individuals instantly discover **scholarships, government schemes, grants, fellowships, and internships** they qualify for.

### Key Highlights (Prompt 1)
- **Modern Material 3 UI:** Royal Indigo + Emerald + Amber palette with crisp rounded cards, subtle borders, custom gradient hero banner, and animated circular match score rings.
- **Full Light & Dark Theme:** Automatic system theme support plus an in-app cycle toggle (System / Light / Dark).
- **Live Eligibility Scoring Engine:** Deterministic rule-based scoring (`EligibilityEngine`) evaluating education level, annual family income, age range, minimum academic score, and interest tags.
- **5 Core Screens:**
  - **Home** — Eligibility readiness hero card, 4-tile **Quick Access** strip (`Check Match`, `Saved List`, `Doc Vault`, `Deadlines`), 2-column **Scholarship Categories** grid with live counts, **Government Services** carousel with step-by-step detail sheets, quick stats, top matches carousel, and closing-soon list.
  - **Explore** — Real-time search, category filters, and "Eligible Only" toggle ranked live by score, pre-filtered seamlessly from Home shortcuts.
  - **Checker** — Interactive profile builder with sliders and chips that recalculates every match in real time.
  - **Saved** — Bookmark manager and application status tracker (`Saved` → `Preparing` → `Submitted`).
  - **Profile** — Dedicated **Student Profile** editor with name, age stepper, education level, institution, course, year of study, academic score, annual family income presets, and full location details (state, city, district, PIN code) plus live completeness bar.
- **Opportunity Detail Sheet:** Full breakdown of matched vs. missing eligibility criteria, benefits, deadlines, and required documents checklist.
- **Offline-First Auth & Catalog:** Local email & password **Login** and **Register** pages (salted password hashing, password strength meter, demo account `kavya@eligia.app` / `Eligia123`, Forgot Password flow, Guest mode, and Account Sign-Out sheet), plus 12 curated opportunities ready immediately.
- **Multilingual UI (English & Tamil):** One-tap language toggle (**EN / தமிழ்**) in the Home AppBar and Account sheet, powered by `lib/l10n/app_strings.dart`.
- **Secure Backend & Database Layer:** Relational schema (`student_profiles`, `scholarships`, `applications`, `uploaded_documents`) and swappable `EligiaBackendRepository` / `SecureLocalDatabase` with integrity checksums, live sync status sheet, and snapshot export.
- **Admin Dashboard (CRUD):** Built-in administrator console to add, edit, and delete scholarship listings in real time with KPI counts and confirmation dialogs.
- **Notifications Center:** In-app notification bell with live unread badge informing students about new scholarships, application status changes, and closing-soon deadlines.
- **Automated CI APK Builds:** GitHub Actions workflow runs `flutter analyze`, `flutter test`, and builds the release APK on every push.

---

## Repository Structure

```text
eligia/
├── .github/workflows/build-apk.yml   # Automated analyze, test & APK build
├── apk/                              # Final release APK (commit #41)
├── assets/                           # Branding & screenshots
├── docs/prompts/                     # Prompt progression logs
├── greatest/                         # Untouched reference template folder
├── Source-Code/                      # Flutter Android application
│   ├── android/                      # Android Gradle (Kotlin DSL) scaffold
│   ├── lib/                          # App theme, models, engine, state, UI
│   └── test/                         # Unit & widget tests
├── CHANGELOG.md
├── IMPLEMENTATION_PLAN.md
└── README.md
```

---

## Running & Building

```bash
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

Because Java, Flutter, and the Android SDK are not installed on the local development machine, APK builds and checks are executed automatically via [`.github/workflows/build-apk.yml`](.github/workflows/build-apk.yml).

---

## Commit Progression

- **Baseline:** 3 commits
- **Prompt 1:** 7 commits (config, Android scaffold, design system, data & scoring engine, UI screens, tests, CI/docs)
- **Prompt 2:** 5 commits (home screen redesign with scholarship categories, government services, quick-access options, interactive sheets, tests, docs)
- **Prompt 3:** 5 commits (email & password login/registration, validators, local auth service, account sheet, tests, docs)
- **Prompt 4:** 5 commits (student profile page with name, age, education, income, location, Profile tab, tests, docs)
- **Prompt 5:** 5 commits (recommendations engine, Scholarships Dashboard, Home integration, tests, docs)
- **Prompt 6:** 5 commits (scholarship search by name, state, and education level, Explore UI filters, tests, docs)
- **Prompt 7:** 5 commits (automatic profile-based eligibility checker, What-If simulator, tests, docs)
- **Current Total:** **40 / 40 commits**
- **Commit #41:** Reserved for the final verified release APK (`apk/Eligia-v1.0.0.apk`).

See [CHANGELOG.md](CHANGELOG.md) and [docs/prompts/](docs/prompts/) for details.
