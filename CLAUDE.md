# CLAUDE.md — Sprout 🌱 (caveman notes)

Plant care app. Scan QR (plant name, common or scientific) OR type name → fetch info → show photo, names, description, care guide, toxicity, sun/water → track watering + fertilizing local → local reminder notifications. Flutter. Dark theme: black/green + orange accent. Bilingual EN + NL.

## Run (NO api key needed)
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed + hive adapters
flutter gen-l10n                                            # AppLocalizations (EN/NL)
flutter run -d chrome            # sim/web: no camera, use manual name field
flutter run --release -d <id>    # physical iPhone: QR scan works
flutter analyze && flutter test  # 24 tests, must stay green
```
VS Code: launch configs `Sprout`, `Sprout (release)`, `Sprout (Chrome)` in `.vscode/launch.json`. No dart-define anymore.

## Architecture — streamlined cubits, NO repository layer
```
View → Cubit → ( PlantApi | GardenStore | NotificationService )   wired by get_it
```
- `lib/core/` — theme, di/locator, care utils (watering_schedule, pet_toxicity), l10n label map (care_labels), net/dio_errors
- `lib/data/` — models (freezed: plant, saved_plant), plant_api, gbif_api, wikipedia_api, garden_store, notification_service, hive/ (generated adapters)
- `lib/features/` — garden, scan, detail, settings  (each cubit/ + view/)
- `lib/l10n/` — app_en.arb / app_nl.arb → gen-l10n
- `lib/widgets/` — PlantImage, CareChip, LeafIllustration

Models freezed. Cubit states = freezed sealed unions (scan). DI singletons in `core/di/locator.dart` set up in `main.dart` after Hive opens.

## Data sources (all free, key-less). Perenual + Permapeople were DROPPED.
Lookup pipeline in `plant_api.dart`:
1. **Wikipedia opensearch** → fix typo, resolve to canonical title (this does the fuzzy matching, NOT gbif).
2. probe summary → detect **disambiguation** (type==disambiguation OR extract has "may refer to"). If disambig, identify via gbif search on ORIGINAL query (searching the disambig title gives junk).
3. **GBIF** `species/match` (+ `species/search` fallback) → scientific name + stable taxon id (= Hive key) + vernacular common names. CONFINED to kingdom **Plantae** (`kingdom=Plantae` hint, `highertaxonKey=6`, accept only EXACT/FUZZY). Non-plant (asdf, bmw m3, animals) → notFound. A confirmed GBIF plant taxon is REQUIRED.
4. **Wikipedia summary** (by scientific name) → real photo + EN/NL description.
5. **Wikipedia sections** `Cultivation/Care` + `Toxicity` → care guide prose + toxicity. Section heading match is multilingual (verzorging|teelt|kweek|cultivation|care + giftig|toxic|poison).
6. common name = gbif vernacular that appears in the Wikipedia lead sentence (else most-frequent). Stops obscure names like "Ceriman" for Monstera → picks "Swiss Cheese Plant".

Pet-toxicity = tri-state (`pet_toxicity.dart`): toxic / safe / unknown, negation-aware ("non-toxic to cats" = safe). Detail shows orange "Toxic to pets" or green "Safe for pets" banner, or nothing.

Care/sun comes from the prose only (no structured source). watering/sunlight/careLevel/cycle fields on Plant exist but UNUSED (kept to avoid hive migration).

## Local storage — Hive (hive_ce)
Box `garden`, key = taxon id. `SavedPlant` = Plant snapshot + `lastWatered`, `lastFertilized`, `wateringIntervalDays` (default 7), `fertilizingIntervalDays` (default 14), `addedAt`. Adapter generated (`hive/hive_adapters.dart` + registrar). Add hive field → re-run build_runner; freezed `@Default` covers old records.

## Reminders (flutter_local_notifications 22 — NAMED params)
`GardenStore.rebuildReminders()` runs on every mutation + startup: cancelAll + reschedule. Groups plants by (care type, due day) → **combines** same-day same-type into ONE notification ("3 plants need water: A, B, C"). Reminder time = (last care ?? addedAt) + interval, at 09:00 local; if past → next 09:00. iOS `presentBanner/Alert/Sound: true` so it shows in foreground too. 🔔 test button (garden app bar) fires in ~5s.

## Care status / overview
`WateringSchedule.status(intervalDays, last)` → unknown/ok/dueSoon/overdue (generic, used for both water + fert). Garden card shows both last-watered + last-fertilized; highlights card (orange border + "Needs care" chip) when either due/overdue. Long-press card → delete.

## Scan
`mobile_scanner` 7. On result → `pushReplacement` to detail (camera stops, no re-detect loop — this fixed the "rescan re-opens / doesn't re-add" bug). `DetailCubit` checks LIVE `store.contains(id)`, not stale state. Manual entry field always available (sim/web have no camera).

## Gotchas
- **mobile_scanner 7 needs iOS 15.5+** — Podfile `platform :ios, '15.5'` + `IPHONEOS_DEPLOYMENT_TARGET = 15.5`. If "Module not found": bump target + `pod install`.
- **FLN 22** = all named params (`initialize(settings:)`, `zonedSchedule(id:..., scheduledDate:..., notificationDetails:..., androidScheduleMode:...)`, `cancel(id:)`). Android: core-library desugaring + POST_NOTIFICATIONS + boot receivers (already in build.gradle.kts / manifest).
- **flutter_timezone 5** → `getLocalTimezone()` returns `TimezoneInfo`, use `.identifier`.
- Notification copy is locale-set from `GardenPage.build` via `NotificationService.setCopy(NotificationCopy)` (data layer has no l10n context).
- App icon: source `assets/icon/*.svg` → png via `rsvg-convert` → `dart run flutter_launcher_icons` (config in pubspec). Regenerate if logo changes.

## iOS signing / install on a phone
Project on Automatic signing. For a personal phone use team **86F2779AWJ** (Leon personal) in Xcode → Signing. Forgotten `.p12` password is irrelevant (cert already in keychain; just regenerate dev certs free if needed). Friend's phone (plugged in): set team, enable Developer Mode on phone, `flutter run --release -d <id>`, then Trust cert on phone. Free cert apps expire after 7 days. Google account for any API signups: sprouttheapp@gmail.com.

## Conventions
- Caveman comms with this user (see ~/.claude). Premium UI expected (flutter_animate, shimmer, Hero, google_fonts). Keep EN+NL in sync in both ARB files, then `flutter gen-l10n`.
- After ANY change: `flutter analyze` clean + `flutter test` green.
