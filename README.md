# 🌱 Sprout — Plant Care

Scan a plant's QR code (containing a common or scientific name), fetch its
profile, and track watering & fertilizing locally. Flutter + Cubits, Hive
storage, Dutch & English.

## Data sources (all free, no key)

A lookup resolves a (possibly misspelled) name and assembles data from two
key-less sources:

| Source | Provides |
|---|---|
| [Wikipedia](https://www.mediawiki.org/wiki/API:REST_API) | typo-fix + resolve, real photo, EN/NL description, care-guide + toxicity sections |
| [GBIF](https://www.gbif.org/developer/summary) | canonical scientific name, stable id, EN/NL common name |

Pipeline: `Wikipedia opensearch (resolve typo) → GBIF (names + id) → Wikipedia summary (photo + description) + care/toxicity sections`.

Sun/water guidance comes from the Wikipedia care prose. The watering reminder
uses a **per-plant interval** you set on the detail screen (default 7 days).
Content is **CC BY-SA** — credited on the detail screen.

## Setup

No API key required.

```bash
flutter pub get
dart run build_runner build   # freezed models + Hive adapters
flutter gen-l10n              # AppLocalizations (EN/NL)
```

## Run

```bash
# Chrome / iOS simulator (no camera — use the manual name field):
flutter run -d chrome

# Physical iPhone (QR scanning works):
flutter run -d <device-id>
```

## Architecture

Streamlined cubit architecture — **no repository layer**. Cubits depend
directly on two data sources, wired via `get_it`:

```
View → Cubit → ( PlantApi  |  GardenStore (Hive) )
                    └─ orchestrates GbifApi · WikipediaApi
```

```
lib/
  core/      config, theme, DI, care utilities, localized label mapping
  data/      models (freezed), plant_api.dart, garden_store.dart, hive adapters
  features/  garden · scan · detail · settings  (each: cubit/ + view/)
  l10n/      app_en.arb / app_nl.arb → AppLocalizations
  widgets/   shared premium widgets
```

- **Models & states**: `freezed` (immutable models + sealed union states).
- **i18n**: `gen-l10n`; follows the device locale with a manual toggle
  (persisted). UI/labels localized; description + common name fetched in the
  active language (EN/NL) from Wikipedia/GBIF.
- **UX**: `flutter_animate` (staggered reveals, scan line), `shimmer`
  skeletons, Hero image transitions, coded `LeafIllustration` (swap for
  Lottie/SVG assets in `assets/`).

## Test

```bash
flutter analyze
flutter test
```
