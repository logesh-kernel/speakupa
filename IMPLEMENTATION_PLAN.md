# Implementation Plan — SpeakUp (Public Speaking & Presentation Coach)

> **App Name:** SpeakUp (`speakup`)  
> **Statement:** An offline-first public speaking training and presentation coach that helps students, professionals, and first-time speakers build confidence, master delivery, and deliver polished presentations through 10 structured lessons and hands-on practice tools.  
> **Platform:** Android & Web (Flutter `3.50.3` / Dart `^3.14.3` / `material_ui: ^1.14.0`)  
> **Working Folder:** `Source-Code/` *(currently holds the `rainwater_calculator` starter template—will be refactored to `SpeakUp` during M1)*  
> **Status:** Draft — awaiting approval before writing app code

---

## 1. Goal & Outcome

Help anyone go from nervous speaker to confident presenter through a **10-lesson guided curriculum** paired with an interactive **Practice tab** for real-time rehearsal.

**"Done" looks like:** A clean, responsive, offline-first Material 3 app (light + dark mode) with 4 bottom-navigation tabs (**Home**, **Lessons**, **Practice**, **Progress**), all 10 complete public speaking & presentation lessons with key takeaways and mini-quizzes, an active Practice Studio (speech timer with pacing cues, filler-word tap counter, cue-card/teleprompter view, random topic prompts, vocal warmups, and self-assessment checklist), persistent local progress via `shared_preferences`, passing `flutter analyze` and `flutter test`, 6 real screenshots in `assets/screenshots/`, and release APK/AAB artifacts in `apk/`.

---

## 2. App Architecture

A lightweight, **layered feature-first MVVM / ChangeNotifier** architecture using Flutter's built-in `ChangeNotifier` / `ListenableBuilder` (zero extra state-management dependencies needed):

```text
┌──────────────────────────────────────────────────────────┐
│  UI Layer (Screens & Reusable Widgets)                   │
│  Home • Lessons • LessonDetail • Practice • Progress     │
│  + SettingsSheet (Theme, Defaults, Data Reset)           │
└───────────────────────────┬──────────────────────────────┘
                            │ listens / dispatches
┌───────────────────────────▼──────────────────────────────┐
│  State Layer (ChangeNotifier Controllers / Providers)    │
│  AppState (theme mode, user preferences, daily goal)     │
│  LessonsController (10 lessons, completion, quiz score)  │
│  PracticeController (timer, WPM, filler counter, prompts)│
│  ProgressController (streaks, stats, session history)    │
└───────────────────────────┬──────────────────────────────┘
                            │ uses
┌───────────────────────────▼──────────────────────────────┐
│  Domain & Core Layer                                     │
│  Models (Lesson, LessonQuiz, PracticeSession, CueCard,   │
│          WarmupExercise, SpeechPrompt, AppPreferences)   │
│  Core (LessonSeedData [10 lessons], PaceCalculator)      │
└───────────────────────────┬──────────────────────────────┘
                            │ persists via
┌───────────────────────────▼──────────────────────────────┐
│  Service Layer (Offline-First Persistence)               │
│  LocalStorageService (SharedPreferences + JSON codec)    │
└──────────────────────────────────────────────────────────┘
```

### Navigation
`IndexedStack` + Material 3 `NavigationBar` with 4 primary tabs (preserving state when switching tabs):

| Index | Label | Icon (Outlined / Filled) | Screen |
| :---: | --- | --- | --- |
| `0` | **Home** | `home_outlined` / `home` | `HomeScreen` |
| `1` | **Lessons** | `menu_book_outlined` / `menu_book` | `LessonsScreen` *(pushes `LessonDetailScreen`)* |
| `2` | **Practice** | `mic_outlined` / `mic` | `PracticeScreen` |
| `3` | **Progress** | `insights_outlined` / `insights` | `ProgressScreen` |

*(A settings icon in the top bar opens `SettingsSheet`.)*

---

## 3. Screens (One-Line Each)

| Screen | Purpose |
| --- | --- |
| **Home (`HomeScreen`)** | Welcoming hero card ("Continue Lesson X" / "Quick Practice"), today's streak & completion KPIs, daily speaking tip, and quick-launch chips (1-Min Impromptu, Breathing Reset, Cue Cards). |
| **Lessons (`LessonsScreen`)** | Structured 10-lesson roadmap showing module grouping, estimated reading time, completion checkmarks, quiz score badges, and progress bar. |
| **Lesson Detail (`LessonDetailScreen`)** | Clean distraction-free reader for each lesson: objective, concise talking points, Do/Don't comparison cards, actionable exercise, 2-question mini-quiz, **"Mark Complete"**, and **"Practice This Skill"** button. |
| **Practice (`PracticeScreen`)** | Interactive Practice Studio with segmented modes: **(1) Timer & Pacing** (1/2/3/5/10 min presets, start/pause/reset, color-coded pacing warnings, live filler-word tap counter), **(2) Topic Prompts** (random impromptu prompts by category), **(3) Cue Cards** (create/edit/step through clean presentation talking-point cards), and **(4) Vocal Warmups** (guided breathing & tongue-twister timers). |
| **Progress (`ProgressScreen`)** | Dashboard of completed lessons (X/10), total practice minutes, current streak, average self-confidence rating, recent practice session history with notes/filler counts, and filter/delete with Undo. |
| **Settings Sheet (`SettingsSheet`)** | Toggle Light / Dark / System theme, default timer length, filler-word tracking toggle, daily practice goal, and clear/reset local data with confirmation. |

---

## 4. The 10-Lesson Curriculum

All 10 lessons are bundled offline in `Source-Code/lib/core/lessons_seed_data.dart` and ordered from fundamentals to polished presentation delivery:

| # | Module | Lesson Title | Core Skill Covered | Linked Practice Mode |
| :---: | --- | --- | --- | --- |
| **1** | Foundations | **Overcoming Stage Fright** | Reframing nerves, box breathing (4-4-4-4), grounding stance before you speak | Breathing Warmup |
| **2** | Foundations | **Posture, Presence & Eye Contact** | Open stance, purposeful movement, triangle eye-contact rule, confident entrance | Timer (1-min intro) |
| **3** | Voice & Delivery | **Vocal Clarity, Pace & Pauses** | Optimal pace (120–150 WPM), power of the 2-second pause, projecting without shouting | Pace Timer |
| **4** | Voice & Delivery | **Eliminating Filler Words** | Catching "um / uh / like / you know", replacing fillers with clean silent pauses | Filler Counter |
| **5** | Structure | **Structuring a Winning Speech** | Hook → Core Points (Rule of 3) → Memorable Close framework for any talk | Cue Cards |
| **6** | Structure | **Crafting Strong Openings & Closes** | Story, question, and stat hooks; ending with a clear call to action (never "that's it") | Topic Prompts |
| **7** | Presentations | **Designing Clean, Neat Slides** | One idea per slide, readable typography, minimal text, visual hierarchy over clutter | Cue Cards |
| **8** | Presentations | **Storytelling & Audience Engagement** | Painting vivid examples, rhetorical questions, relatable analogies, pacing energy | Topic Prompts |
| **9** | Q&A & Polish | **Handling Q&A & Tough Moments** | Listen-pause-reframe-answer method, gracefully saying "I'll follow up", recovering from slips | Topic Prompts (Q&A) |
| **10** | Mastery | **Full Presentation Rehearsal Checklist** | End-to-end timed run-through, room/tech check, body language & vocal polish rubric | Full Rehearsal Timer |

---

## 5. Data Models

Located in `Source-Code/lib/models/`:

1. **`Lesson` (immutable model)**
   - `id`: `int` (`1`–`10`)
   - `module`: `String` (`Foundations`, `Voice & Delivery`, `Structure`, `Presentations`, `Q&A & Polish`, `Mastery`)
   - `title`: `String`
   - `subtitle`: `String`
   - `durationMinutes`: `int`
   - `objective`: `String`
   - `sections`: `List<LessonSection>` (heading, bullet points, optional callout tip)
   - `doList`: `List<String>` / `dontList`: `List<String>`
   - `practicePrompt`: `String`
   - `recommendedPracticeMode`: `PracticeMode`
   - `quiz`: `List<QuizQuestion>` (question, options, `correctIndex`, explanation)

2. **`LessonProgress` (`toJson()` / `fromJson()`)**
   - `lessonId`: `int`
   - `isCompleted`: `bool`
   - `quizScore`: `int?`
   - `completedAt`: `DateTime?`

3. **`PracticeMode` (enum)**
   - `timer`, `prompts`, `cueCards`, `warmups`

4. **`PracticeSession` (`toJson()` / `fromJson()`)**
   - `id`: `String`
   - `mode`: `PracticeMode`
   - `title`: `String` (e.g., prompt or cue-card deck name)
   - `durationSeconds`: `int`
   - `targetDurationSeconds`: `int`
   - `fillerCount`: `int`
   - `confidenceRating`: `int` (`1`–`5`)
   - `notes`: `String?`
   - `createdAt`: `DateTime` (ISO-8601)

5. **`CueCard` (`toJson()` / `fromJson()` / `copyWith()`)**
   - `id`: `String`
   - `title`: `String`
   - `bulletPoints`: `List<String>` (max 3–4 short bullets per card to enforce neat slides/notes)
   - `targetSeconds`: `int`
   - `order`: `int`

6. **`SpeechPrompt` & `WarmupExercise` (const models)**
   - `SpeechPrompt`: `id`, `category` (`Impromptu`, `Storytelling`, `Persuasive`, `Q&A`), `prompt`, `suggestedSeconds`
   - `WarmupExercise`: `id`, `title`, `type` (`Breathing`, `Articulation`, `Vocal`), `instructions`, `durationSeconds`

7. **`AppPreferences` (`toJson()` / `fromJson()`)**
   - `themeMode`: `ThemeMode` (`system`, `light`, `dark`)
   - `defaultTimerSeconds`: `int` (default `120`)
   - `dailyGoalMinutes`: `int` (default `10`)
   - `showFillerCounter`: `bool` (default `true`)

---

## 6. Offline Storage Strategy

Uses the already-installed `shared_preferences: ^2.5.3` plugin—**100% offline-first**, no backend or login required, works on both **Android and Web (`localStorage`)**.

| Storage Key | Type | Contents |
| --- | --- | --- |
| `su_lesson_progress_v1` | `String` (JSON map) | Completion status, quiz scores, and timestamps for Lessons 1–10 |
| `su_practice_sessions_v1` | `String` (JSON array) | Saved practice session logs (newest first) |
| `su_cue_cards_v1` | `String` (JSON array) | User's custom presentation cue cards (seeded with 3 starter cards) |
| `su_prefs_v1` | `String` (JSON object) | Theme mode, default timer, daily goal, filler-counter toggle |
| `su_schema_version` | `int` | Current schema version (`1`) for safe future migrations |

**Safeguards:**
- Corrupt or missing JSON gracefully falls back to clean defaults / starter cue cards without crashing.
- Streaks are computed deterministically from `PracticeSession.createdAt` and `LessonProgress.completedAt` dates.
- Session / cue-card deletions support a timed **Undo** snackbar.

---

## 7. Themes & Design System

Built with **Material 3** (`useMaterial3: true`) in `Source-Code/lib/theme/app_theme.dart`:

- **Brand Palette:** Confident Indigo-Teal — seed `Color(0xFF28559A)` with warm amber secondary accent `Color(0xFFE08E36)` for streaks, timer warnings, and active rehearsal cues.
- **Light Theme:**
  - Scaffold background: `Color(0xFFF6F8FC)`
  - Cards: elevation `0`, rounded `20px`, crisp hairline border (`outlineVariant`)
  - Hero card: smooth primary → tertiary gradient
- **Dark Theme:**
  - Scaffold background: `Color(0xFF0E131B)`
  - Cards: elevation `0`, rounded `20px`, subtle elevated surface tint
- **Timer Visual States:** Green/Teal (on pace) → Amber (final 20% warning) → Coral/Red (over time).
- **Accessibility:** ≥ `48×48` tap targets (especially the filler-word tap pad and timer controls), `tabularFigures` for running timers, dynamic font scaling, and semantic labels.

---

## 8. Folder Structure (`Source-Code/lib/`)

```text
Source-Code/lib/
├── main.dart                         # App entry point, loads LocalStorageService & AppState
├── app.dart                          # MaterialApp, themes, NavigationBar + IndexedStack shell
├── core/
│   ├── constants.dart                # Storage keys, timer presets, pacing thresholds
│   ├── lessons_seed_data.dart        # All 10 complete lessons, quizzes, Do/Don't lists
│   └── practice_seed_data.dart       # Topic prompts, vocal warmups, starter cue cards
├── models/
│   ├── app_preferences.dart          # Theme, timer defaults, daily goal
│   ├── cue_card.dart                 # Presentation cue card model (JSON codec)
│   ├── lesson.dart                   # Lesson, LessonSection, QuizQuestion, LessonProgress
│   ├── practice_mode.dart            # PracticeMode enum
│   ├── practice_session.dart         # Saved rehearsal log model (JSON codec)
│   ├── speech_prompt.dart            # Impromptu / Q&A prompt model
│   └── warmup_exercise.dart          # Breathing / articulation / vocal warmup model
├── providers/
│   ├── app_state.dart                # ChangeNotifier: themeMode & preferences
│   ├── lessons_controller.dart       # ChangeNotifier: 10 lessons, completion & quiz tracking
│   ├── practice_controller.dart      # ChangeNotifier: timer, filler counter, prompts, cue cards
│   └── progress_controller.dart      # ChangeNotifier: streaks, stats, session history CRUD
├── routes/
│   └── app_routes.dart               # Tab indices & navigation helpers
├── screens/
│   ├── home_screen.dart              # Tab 0: Continue hero, streak KPIs, quick practice, tip
│   ├── lessons_screen.dart           # Tab 1: 10-lesson roadmap grouped by module
│   ├── lesson_detail_screen.dart     # Full lesson reader, Do/Don't cards, mini-quiz, CTA
│   ├── practice_screen.dart          # Tab 2: Timer+Filler, Prompts, Cue Cards, Warmups
│   └── progress_screen.dart          # Tab 3: Completion stats, streaks, session log
├── services/
│   └── local_storage_service.dart    # SharedPreferences wrapper for all local JSON stores
├── theme/
│   └── app_theme.dart                # Material 3 light & dark ThemeData
├── utils/
│   ├── formatters.dart               # Timer MM:SS, relative dates, durations
│   └── streak_calculator.dart        # Consecutive active-day streak calculation
└── widgets/
    ├── cue_card_deck_view.dart       # Swipe/step presentation cue cards + add/edit dialog
    ├── do_dont_card.dart             # Side-by-side / stacked Do vs Don't visual card
    ├── kpi_metric_card.dart          # Reusable stat card for Home & Progress
    ├── lesson_quiz_card.dart         # Interactive 2-question mini-quiz with feedback
    ├── lesson_tile.dart              # Roadmap lesson card with status & quiz badge
    ├── practice_save_sheet.dart      # Post-practice self-rating (1-5) & reflection sheet
    ├── practice_timer_panel.dart     # Countdown/stopwatch ring, presets & filler tap counter
    ├── session_history_tile.dart     # Saved practice session card with filler & rating chips
    ├── settings_sheet.dart           # Theme, defaults, daily goal & reset data modal
    └── warmup_player_card.dart       # Guided breathing/tongue-twister countdown card
```

---

## 9. Six Milestones (M1 – M6)

Each milestone is a small, compilable, commit-ready increment verified with `flutter analyze` and `flutter test`.

| Milestone | Scope / Deliverable | Verification | Screenshot |
| --- | --- | --- | --- |
| **M1 — Foundation, Models & 10-Lesson Curriculum** | Rename/refactor `Source-Code/` from the `rainwater_calculator` placeholder to **SpeakUp** (removing old rainwater screens), add all `models/`, `core/lessons_seed_data.dart` (all 10 full lessons), `core/practice_seed_data.dart`, `services/local_storage_service.dart`, `utils/`, and `AppState`. Add unit tests for models, storage fallback, and streak calculator. | `flutter analyze` (0 errors) + `flutter test` (unit tests pass) | `assets/screenshots/01-home-shell.png` |
| **M2 — Lessons Roadmap & Lesson Detail Reader** | Build `LessonsController`, `LessonsScreen` (10 lessons grouped by module with progress bar), and `LessonDetailScreen` (reader, Do/Don't cards, interactive 2-question `LessonQuizCard`, Mark Complete, and "Practice This Skill" deep link into Practice tab). | `flutter analyze` + widget tests for lesson completion & quiz scoring | `assets/screenshots/02-lessons.png` |
| **M3 — Practice Studio: Timer, Filler Counter & Save Flow** | Build `PracticeController`, `PracticeScreen` segmented shell, `PracticeTimerPanel` (preset durations, color-coded pacing warnings, tactile filler-word tap counter), and `PracticeSaveSheet` (1–5 confidence self-rating + reflection note saved offline). | `flutter analyze` + tests for timer states, filler counter & session save | `assets/screenshots/03-practice-timer.png` |
| **M4 — Practice Studio: Prompts, Cue Cards & Warmups** | Complete the remaining Practice tab modes: **Topic Prompts** (category filter + randomizer), **Cue Cards** (`CueCardDeckView` with starter cards, add/edit/delete, clean rehearsal view), and **Vocal Warmups** (`WarmupPlayerCard` with guided 4-4-4-4 breathing & articulation timers). | `flutter analyze` + widget tests for cue card CRUD & prompt cycling | `assets/screenshots/04-practice-cue-cards.png` |
| **M5 — Progress Dashboard & Enhanced Home Screen** | Build `ProgressController`, `ProgressScreen` (X/10 lessons completed, total practice minutes, streak, average confidence, searchable/filterable session history with Undo delete), and upgrade `HomeScreen` with "Continue Lesson" hero card, daily KPIs, daily tip, and quick-launch Practice chips. | `flutter analyze` + tests for progress stats, streaks & Home navigation | `assets/screenshots/05-progress.png` |
| **M6 — Settings, Dark Mode Polish & Release Prep** | Build `SettingsSheet` (Light / Dark / System theme, default timer, daily goal, filler-counter toggle, clear data confirmation), wire persisted theme switching in `app.dart`, polish accessibility/contrast, and verify final release APK/AAB build. | `flutter analyze` + full `flutter test` + `flutter build apk/appbundle` check | `assets/screenshots/06-dark-mode-settings.png` |

---

## 10. Screenshot Plan

Saved sequentially to `assets/screenshots/` from Chrome (`flutter run -d chrome --web-port=8080`, maximized) and referenced in each milestone's `CHANGELOG.md` entry:

| # | File | Milestone | What It Shows |
| :---: | --- | --- | --- |
| `01` | `assets/screenshots/01-home-shell.png` | M1 | Clean SpeakUp shell with 4-tab `NavigationBar` and Home hero |
| `02` | `assets/screenshots/02-lessons.png` | M2 | 10-lesson curriculum roadmap showing modules, checkmarks, and quiz badges |
| `03` | `assets/screenshots/03-practice-timer.png` | M3 | Practice tab with active speech timer, pacing indicator, and filler-word counter |
| `04` | `assets/screenshots/04-practice-cue-cards.png` | M4 | Practice tab showing presentation cue cards deck & rehearsal controls |
| `05` | `assets/screenshots/05-progress.png` | M5 | Progress tab with X/10 completion, streak, practice time, and session history |
| `06` | `assets/screenshots/06-dark-mode-settings.png` | M6 | Dark mode active with `SettingsSheet` open (theme, timer default, daily goal) |

---

## 11. Listing Strategy (Store & Repository Presentation)

### Store / Showcase Identity
- **App Title (≤30 chars):** `SpeakUp: Public Speaking`
- **Short Description (≤80 chars):** `10 guided lessons, speech timer, filler counter & cue cards. 100% offline.`
- **Category:** Education / Productivity (Communication Skills)
- **Pricing / Monetization:** Free, ad-free, no account required, 100% offline.

### Full Description Messaging Pillars
1. **10 Structured Lessons:** Go step by step from overcoming stage fright to mastering pacing, storytelling, slide design, and Q&A.
2. **Active Practice Studio:** Rehearse with a built-in pacing timer, one-tap filler-word counter, random impromptu prompts, clean cue cards, and guided breathing warmups.
3. **Neat Presentation Focus:** Learn how to keep slides uncluttered and structure every talk with a strong hook, three clear points, and a memorable close.
4. **Private, Offline Progress:** Track completed lessons, quiz scores, daily streaks, and self-confidence ratings directly on your device—no sign-in or mic recording uploads required.
5. **Focused Material 3 Design:** Calm, distraction-free light and dark themes built for comfortable reading and quick rehearsal anywhere.

### Discovery Keywords
`public speaking`, `presentation skills`, `speech practice`, `speech timer`, `filler word counter`, `cue cards`, `confidence`, `communication coach`, `offline learning`

### Visual Asset Checklist
- **Screenshots:** Lead store listings with `02-lessons.png` (10-lesson roadmap) and `03-practice-timer.png` (active practice studio), followed by `04-practice-cue-cards.png`, `05-progress.png`, and `06-dark-mode-settings.png`.
- **App Icon:** Add a `1024×1024` PNG to `assets/icon.png` (minimalist microphone + podium/wave icon on `#28559A` indigo-blue background) and run `dart run flutter_launcher_icons`.
- **README Alignment:** Update [README.md](file:///c:/Users/Ash/Desktop/speakupa/README.md) with SpeakUp's description, 10-lesson overview, screenshots gallery, and release APK/AAB details after M6.
- **Privacy Positioning:** Emphasize *"100% offline — no account, no cloud audio uploads, all progress stays on your device."*

---

## 12. Risks & Open Questions

1. **Replacing Existing Template Files:** `Source-Code/` currently contains the `rainwater_calculator` placeholder files (`dashboard_screen.dart`, `calculator_screen.dart`, `history_screen.dart`, `guide_screen.dart`, and `name: rainwater_calculator` in `pubspec.yaml`). M1 will replace them cleanly with SpeakUp files and update `pubspec.yaml` to `name: speakup`.
2. **Microphone Recording Scope:** To stay reliable offline across both Android and Web with zero extra permissions/plugin issues, v1 focuses on **timer + pacing cues + one-tap filler counter + cue cards + warmups**. Optional audio playback/recording can be added as a post-v1 enhancement if desired.
3. **Missing `assets/icon.png`:** Regular builds succeed with the default Flutter icon; `dart run flutter_launcher_icons` requires `assets/icon.png` to be added first.
4. **Unresolved Merge Conflicts in `setup/`:** `setup/AGENTS.md`, `setup/COMMIT_COMMAND.md`, `setup/README.md`, and `setup/keylogger/README.md` still contain committed conflict markers from `c3486bc ( add)`. These should be cleaned up before running `/commit`.
5. **Branch Name:** The repository uses `main` (tracking `origin/main`).
