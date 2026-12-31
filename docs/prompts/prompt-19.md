# Prompt 19 Log

**Date:** 2026-12-31

## User Prompt
> Prompt:19 Integrate a location-based feature to help students find nearby government service centres.After each prompt,the prompt should be push and commited to the repo at last after the app creation,40 commit should be there 41th should be the apk

## Deliverables
- Added `ServiceCentre` and `ServiceCentreDirectory` (`Source-Code/lib/data/service_centres.dart`) ranking e-Sevai / CSC, Revenue / Tahsildar, and Bank DBT centres by the student's `UserProfile` city and distance.
- Added `NearbyCentresScreen` (`Source-Code/lib/screens/nearby_centres_screen.dart`) with type filters, distance badges, service tags, helpline info, and one-tap address copy.
- Linked `NearbyCentresScreen` from `GovernmentServicesScreen` (`Source-Code/lib/screens/government_services_screen.dart`).
- Added `docs/prompts/prompt-19.md` and updated `CHANGELOG.md`.
