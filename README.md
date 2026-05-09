# Tangent

A phone-first, Duolingo-shaped learner for **pandas, matplotlib, linear algebra, and differential calculus** — with every concept grounded in **AI safety** scenarios (interpretability, monitoring, eval, alignment, robustness, anomaly auditing). Two-to-eight minute lessons, three-part flow (Concept → Walkthrough → Practice), spaced-repetition review across all four domains. Offline-only single-user MVP.

> _"the curve always finds you"_

You can download the APK here : https://github.com/SomaxSoma/tangent/releases/tag/v0.1.0
---

## Stack

| Layer | Choice |
|---|---|
| Framework | Flutter 3.41 / Dart 3.11 |
| State | `flutter_riverpod` 2.6 (+ `riverpod_generator`) |
| Routing | `go_router` 14 |
| Persistence | `drift` 2.20 (SQLite) — schema v2 with addColumn migration |
| Models | `freezed` 3 + `json_serializable` |
| UI | `flutter_markdown_plus`, `flutter_math_fork`, `flutter_highlight`, `fl_chart`, `flutter_animate` |
| Type | **Fraunces** (display, italic), **Manrope** (body), **JetBrains Mono** (code) — via `google_fonts` |
| Tests | `flutter_test`, `mocktail` (~60 unit + widget tests) |

**Aesthetic — "Lab Notebook":** terracotta `#D2542A` on parchment `#F6F1E8` light / ink `#0F0E0C` dark.

---

## Quick start

```bash
git clone https://github.com/somaxsoma/tangent.git
cd tangent

# If you don't have Flutter:
git clone --depth 1 -b stable https://github.com/flutter/flutter.git ~/flutter
export PATH="$HOME/flutter/bin:$PATH"

flutter pub get
dart run build_runner build --delete-conflicting-outputs

flutter run -d edge       # web in Microsoft Edge
flutter run -d windows    # native Windows desktop (run `flutter create --platforms=windows .` once)
flutter run -d chrome     # web in Chrome
flutter run               # picks a connected Android/iOS device
```

First launch seeds the bundled lesson content into SQLite (≈ 100–300 ms), then routes to onboarding.

### Hot keys (while `flutter run` is attached)

| Key | Action |
|---|---|
| `r` | Hot reload (preserves widget state) |
| `R` | Hot restart (rebuilds from scratch — needed on schema change) |
| `q` | Quit |
| `v` | Open DevTools |

---

## Project structure

```
lib/
  main.dart                   # eager seed before runApp()
  app.dart                    # MaterialApp.router + theme wiring
  core/
    constants/gamification.dart
    routing/                  # go_router config + redirects
    theme/                    # Lab Notebook tokens
  data/
    db/database.dart          # Drift tables + migrations
    models/                   # freezed: Domain / Module / Topic / Exercise (sealed) / etc.
    repositories/             # ContentRepository, ProgressRepository, SrsRepository, ProfileRepository
    seeds/content_loader.dart # idempotent: assets/content/**.json -> Drift
    srs/sm2.dart              # simplified SM-2
  features/
    onboarding/               # 3-step PageView
    home/
      home_shell.dart         # 4-tab BottomNavigation (Learn / Review / Progress / Settings)
      path_tab.dart           # streak header + domain tabs + module path
      path_screen.dart        # mastery-driven node states + checkpoint tile
    lesson/                   # PageView player: concept -> walkthrough -> practice
      panes/                  # ConceptPane, WalkthroughPane, PracticePane
      exercises/              # MCQ / FillBlank / TypeLine / Numeric renderers
      grading.dart            # pure grading per exercise type
      lesson_controller.dart  # session state + persists on done
    review/                   # SRS-driven Review tab
    checkpoint/               # per-domain test, unlocks at all-mastery >= 2
    progress/                 # stats, 14-day strip, mastery dots, recent mistakes
    settings/                 # theme / daily goal / sound / haptics / display name / reset
  shared/widgets/             # PrimaryButton, AnswerChip, CodeBlock, MathBlock, ...
assets/
  content/<domain>/<module>.json
  icon/icon.png               # app launcher icon
test/                         # ~60 tests
docs/plans/                   # original implementation plan
research/                     # raw + extracted notebook digests
```

---

## Authoring lesson content

Lessons are **data, not code**. Drop a JSON file into `assets/content/<domain>/<file>.json` and `flutter pub get` + relaunch to seed it.

### Per-topic rules

- **Concept** ≤ 90 words.
- **AI safety use-case** in 2 short bullets — every example connects to interpretability, monitoring, eval, alignment, robustness, or anomaly/bias auditing. Never generic ML.
- **Walkthrough** ≤ 12 lines of code or ≤ 3 formulas; every novel token in `lineAnnotations`.
- **Practice ≥ 10 exercises** per topic. Reasonable mix: ~4 MCQ, ~3 fill-blank, ~2 type-line, ~1 numeric. ≥1 exercise tagged `ai_safety`.

### Bundle shape

```jsonc
{
  "domain":  { "id": "...", "slug": "pandas", "name": "Pandas", "blurb": "...", "accentColor": "#D2542A", "iconKey": "table" },
  "modules": [
    {
      "id": "pd_m02", "domainId": "dom_pandas", "sortOrder": 1,
      "title": "Filter, Aggregate, Join", "blurb": "...",
      "prerequisiteIds": ["pd_m01"],
      "topics": [
        {
          "id": "pd_m02_t01", "moduleId": "pd_m02", "sortOrder": 0,
          "title": "loc vs iloc", "estMinutes": 5,
          "tags": ["pandas", "indexing"],
          "conceptMarkdown": "...",
          "useCaseMarkdown": "**AI safety...** ...",
          "walkthroughBlocks": [
            { "type": "text",  "markdown": "..." },
            { "type": "code",  "code": "...", "language": "python", "lineAnnotations": { "1": "..." } },
            { "type": "math",  "latex": "\\nabla f(x)", "caption": "optional" },
            { "type": "table", "columns": ["a","b"], "rows": [["1","2"]] }
          ],
          "exercises": [ /* >= 10, see below */ ]
        }
      ]
    }
  ]
}
```

### Exercise shapes (sealed union, JSON discriminator `type`)

```jsonc
{ "type": "mcq", "id": "...", "topicId": "...", "promptMd": "...",
  "options": ["A","B","C"], "correctIndices": [1],
  "explanationMd": "...", "difficulty": 2, "tags": ["concept"] }

{ "type": "fill_blank", "id": "...", "topicId": "...",
  "templateMd": "import {{1}} as {{2}}",
  "blanks": [
    { "index": 1, "accepts": ["pandas"], "caseSensitive": true },
    { "index": 2, "accepts": ["pd"],     "caseSensitive": true }
  ],
  "explanationMd": "...", "difficulty": 1, "tags": ["syntax"] }

{ "type": "type_line", "id": "...", "topicId": "...",
  "promptMd": "Type the canonical pandas import.",
  "expected": "import pandas as pd",
  "normalizers": ["whitespace", "quote_style"],
  "explanationMd": "...", "difficulty": 2, "tags": ["recall"] }

{ "type": "numeric", "id": "...", "topicId": "...",
  "promptMd": "Derivative of x^2 at x=3?",
  "expected": 6, "tolerance": 0.01,
  "explanationMd": "d/dx x^2 = 2x.", "difficulty": 2, "tags": ["concept"] }
```

`content_bundle_test.dart` validates every bundle parses + round-trips.

---

## Tests

```bash
flutter test                            # all (~60)
flutter test test/data/srs_test.dart    # SM-2 algorithm
flutter analyze                         # static checks
```

Coverage:
- 8 SM-2 algorithm tests (quality buckets, intervals, easiness clamp, hard reset, interval cap)
- Content bundle round-trip per JSON file
- Grading per exercise type
- Normalizer (whitespace, quote, trailing semicolon)
- Widget tests for the four exercise renderers (idle, selected, graded states)

---

## Generating launcher icon + splash

After saving your icon as `assets/icon/icon.png` (square, ≥ 1024×1024 px):

```bash
dart run flutter_launcher_icons         # android / ios / web / windows
dart run flutter_native_splash:create   # cold-boot splash assets
```

Both are configured in `pubspec.yaml`.

---

## Phase progression

| Phase | What landed |
|---|---|
| 1 | Scaffold, deps, Lab Notebook theme, route shell |
| 2 | freezed models, Drift schema, content loader, seed JSON |
| 3 | Onboarding, Home/Path with mastery-driven nodes |
| 4 | Lesson Player + four exercise renderers + grading |
| 5 | SM-2 SRS, Review, Checkpoint, Progress, XP/streak |
| 6 | Motion polish, settings expansion, widget tests, content expansion (5+5 modules), README + icon/splash |

Detailed plan: `docs/plans/2026-04-30-mvp.md`.
