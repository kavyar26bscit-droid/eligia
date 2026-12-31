# Eligia — Implementation Plan

## Goal
Build **Eligia**, a modern and attractive Android mobile application (Flutter + Dart) that helps students and individuals discover **scholarships, government schemes, grants, fellowships, and programs** they qualify for—with instant eligibility scoring, clean Material 3 UI, dark/light themes, and offline-first sample data.

## Project Layout
```
eligia/
├── .github/workflows/build-apk.yml   # CI: analyze, test, build release APK
├── apk/                              # Release APK destination (commit #41)
├── assets/                           # App branding & screenshots
├── docs/prompts/                     # Prompt-by-prompt engineering log
├── greatest/                         # Untouched starter reference directory
├── Source-Code/                      # Flutter Android application
│   ├── android/                      # Android Gradle (Kotlin DSL) config
│   ├── lib/
│   │   ├── data/                     # Curated opportunity catalog
│   │   ├── models/                   # Domain models
│   │   ├── screens/                  # Home, Explore, Checker, Saved, Detail
│   │   ├── services/                 # Deterministic eligibility scoring engine
│   │   ├── state/                    # ChangeNotifier app state
│   │   ├── theme/                    # Material 3 colors, typography, theme
│   │   ├── widgets/                  # Score ring, opportunity cards, badges
│   │   ├── app.dart                  # App shell & NavigationBar
│   │   └── main.dart                 # Entrypoint
│   └── test/                         # Unit & widget tests
├── CHANGELOG.md
├── IMPLEMENTATION_PLAN.md
└── README.md
```

## Screens & Navigation
Bottom `NavigationBar` with 4 core destinations:
1. **Home** — Personalized greeting, hero Eligibility Readiness card with custom animated score ring, quick category shortcuts, top matched carousel, and closing-soon list.
2. **Explore** — Real-time search, category filter chips, match-status filter, rich opportunity cards with bookmark toggle.
3. **Checker** — Interactive profile builder (education level, annual income band, age, academic score, region, interest tags) that dynamically recalculates eligibility scores across the entire catalog.
4. **Saved** — Bookmarked opportunities with application tracker statuses (`Saved`, `Preparing`, `Submitted`) and progress summary.

Supporting modal:
- **Opportunity Detail Sheet** — Full benefit overview, matched vs. missing eligibility criteria breakdown, required documents checklist, deadline indicator, and Save/Status actions.

## Design System
- **Style:** Modern Material 3 with subtle hairline borders, rounded `16–20px` cards, generous spacing, and crisp visual hierarchy.
- **Palette:**
  - Primary: Royal Indigo `#3B49DF` (light) / Luminous Indigo `#8E9AFF` (dark)
  - Secondary (Eligible / Match): Emerald `#0EA572` (light) / `#34D399` (dark)
  - Tertiary (Deadlines / Attention): Amber `#D97706` (light) / `#FBBF24` (dark)
- **Themes:** Full light and dark themes with in-app toggle (System / Light / Dark).

## Commit Progression Plan
- Existing repository baseline: **3 commits**
- Prompt 1 (foundation, design system, models, scoring engine, 4 screens, tests, CI): **7 commits** → **10 / 40**
- Future prompts (Prompt 2+): **30 meaningful feature, polish, persistence, accessibility, and test commits** → **40 / 40**
- Final release commit: **Commit #41** → adds verified release APK built via GitHub Actions to `apk/Eligia-v1.0.0.apk`.

## Verification
- Automated CI via `.github/workflows/build-apk.yml` on GitHub Actions:
  - `flutter pub get`
  - `flutter analyze`
  - `flutter test`
  - `flutter build apk --release` (uploaded as a build artifact until commit #41)
