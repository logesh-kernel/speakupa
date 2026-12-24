# Speakupa

An offline-first **Flutter** mobile and web app that makes public speaking practice easier to study with organized lessons, clear Before-vs-After examples, instant search, and interactive practice tools.

## Problem & Outcome

- **Statement:** Limited opportunities to explore public speaking practice can slow learning and communication. Speakupa makes the topic easier to study with organized content, clear examples, and interactive practice.
- **Outcome:** Users can review public speaking practice using clear examples, searchable content, an actionable readiness checklist, a vocal warm-up routine, a speech outline builder, and a timed impromptu speaking activity.

## Features

- **Learn Tab**
  - Progress overview card tracking studied lessons, checklist completion, and completed impromptu sessions
  - Quick tip card, category chips with live studied counts (e.g. `Structure (1/3)`), and difficulty filter chips
  - 12 structured lessons with key takeaways, sections, mini-exercises, bookmarks, curriculum progress bar, and Next Lesson navigation
- **Examples Tab**
  - Shuffleable Quick Spotlight card at the top
  - 17 curated **Before vs. After** phrasing examples (including body language, pacing, hooks, transitions, storytelling, impromptu responses, and Q&A)
  - Category and difficulty filters, "Why It Works" breakdown, copy-to-clipboard action, and bookmarks
- **Search Tab**
  - Instant offline full-text search across topics, examples, and checklist tips
  - Live result count badges on scope chips (`All`, `Topics`, `Examples`, `Checklist`)
  - Popular keyword chips and persistent recent searches
- **Practice Tab**
  - Expandable **Vocal Warm-Up Routine** (6 quick pre-speech drills with completion tracking)
  - **Speech Outline Builder** (Talk Title, Opening Hook, 3 Key Points, Closing CTA) saved offline with copy & clear actions
  - **Impromptu Speaking Timer** (12 prompts, `30s` / `45s` / `60s` / `90s` / `120s` / `360s` countdown with live accessibility announcements and session counter)
  - 16-item **Speech Readiness Checklist** grouped by phase with progress bar and reset
- **Saved & Settings**
  - System / Light / Dark Material 3 theme toggle
  - Bookmarked topics and examples lists
  - **Copy Progress Summary** plain-text export and **Reset All Progress** confirmation dialog

## Induced Features (Enhancements Added)

| Feature | Where | Description |
|---|---|---|
| **Vocal Warm-Up Data & Routine** | `Practice` | 6 guided pre-speech drills (box breathing, lip trills, resonance, articulation) in an expandable interactive card. |
| **Learn Difficulty Filters** | `Learn` | Combine `Beginner` / `Intermediate` / `Advanced` chips with category filters and a one-tap Clear Filters action. |
| **Category Progress Indicators** | `Learn` | Category chips display live studied counts (e.g. `Structure (1/3)`). |
| **Example Spotlight Card** | `Examples` | Highlights a Before-vs-After example at the top with a Shuffle button. |
| **Speech Outline Builder** | `Practice` | Dedicated offline scratchpad to draft, save, copy, and clear a Hook / 3 Points / Close outline. |
| **Search Scope Result Counts** | `Search` | Live match counts shown inside `All`, `Topics`, `Examples`, and `Checklist` chips. |
| **Expanded Examples Library** | `Examples` | Added 3 body language & pacing comparisons (14 → 17 curated examples). |
| **Lesson Progress & Next Lesson** | `Topic Detail` | Displays `Lesson X of 12` progress bar and a Next Lesson card using `pushReplacement`. |
| **Copy Progress Summary** | `Settings` | Exports studied topics, checklist %, sessions, bookmarks, and outline status to clipboard. |
| **Extended 360s Timer** | `Practice` | Added a 6-minute (`360s`) duration chip with responsive `runSpacing` wrapping. |
| **Accessibility Labels & Tooltips** | App-wide | Explicit `Semantics` labels (including live timer announcements) and control tooltips. |
| **Expanded Test Coverage** | `test/` | `features_test.dart` + `widget_test.dart` verifying 8/8 unit and widget tests. |

## App Flowmap

```mermaid
flowchart TD
    Launch["App Launch (main.dart)"] --> Init["Load SharedPreferences -> StorageService -> AppState"]
    Init --> Shell["HomeShell (Material 3 NavigationBar)"]

    Shell --> Learn["Learn Tab"]
    Shell --> Examples["Examples Tab"]
    Shell --> Search["Search Tab"]
    Shell --> Practice["Practice Tab"]
    Shell --> Settings["Settings & Saved Screen"]

    Learn -->|"Category & Difficulty Filters"| TopicList["12 Curated Lessons"]
    TopicList --> TopicDetail["TopicDetailScreen (Lesson X of 12)"]
    TopicDetail -->|"Mark Studied / Bookmark"| Store[("StorageService (Offline)")]
    TopicDetail -->|"Next Lesson"| TopicDetail

    Examples -->|"Spotlight Shuffle / Filters"| ExList["17 Before-vs-After Examples"]
    ExList --> ExDetail["ExampleDetailScreen"]
    ExDetail -->|"Copy / Bookmark"| Store

    Search -->|"Query + Scope Counts"| SearchResults["Topics, Examples & Checklist"]
    SearchResults --> TopicDetail
    SearchResults --> ExDetail
    SearchResults -->|"Toggle Item / Save Query"| Store

    Practice --> Warmup["Vocal Warm-Up Routine (6 Drills)"]
    Practice --> Outline["OutlineBuilderScreen (Hook, 3 Points, Close)"]
    Practice --> Timer["Impromptu Timer (30s–360s, 12 Prompts)"]
    Practice --> Checklist["Speech Readiness Checklist (16 Items)"]

    Outline -->|"Save / Copy / Clear"| Store
    Timer -->|"Session Complete"| Store
    Checklist -->|"Toggle / Reset"| Store

    Settings -->|"System / Light / Dark"| Store
    Settings -->|"Saved Topics & Examples"| TopicDetail
    Settings -->|"Copy Summary / Reset All"| Store
```

## Project Structure

```text
speakupa/
  Source-Code/              # Flutter app (package: com.example.speakupa)
    lib/
      core/                 # App constants and Material 3 light/dark theme
      models/               # Topic, SpeechExample, ChecklistItem, PracticePrompt, WarmupExercise, SpeechOutline
      data/                 # Bundled offline curriculum, examples, warm-ups, checklist, prompts
      services/             # StorageService (shared_preferences)
      state/                # AppState (ChangeNotifier)
      screens/              # HomeShell, Learn, TopicDetail, Examples, ExampleDetail, Search, Practice, OutlineBuilder, Settings
      widgets/              # Reusable UI cards, comparisons, timer, warm-up routine, empty states
    test/                   # widget_test.dart & features_test.dart (8/8 passing)
  assets/screenshots/       # App screenshots
  apk/                      # Release APK/AAB output directory
  setup/                    # Commit changelog skill, AGENTS.md, keylogger utilities
  IMPLEMENTATION_PLAN.md    # Project architecture and milestone plan
  CHANGELOG.md              # Commit-by-commit progression log
```

## Getting Started

All Flutter commands run from `Source-Code/`:

```powershell
cd Source-Code
flutter pub get
flutter analyze --no-fatal-infos
flutter test
```

### Run Web Preview

```powershell
flutter run -d chrome --web-port=8080
```

Or build and serve statically:

```powershell
flutter build web
python -m http.server 8080 --directory build/web
```

### Build Android Release Artifacts

```powershell
flutter build apk --release
flutter build appbundle --release
```

Latest built release APK: `apk/speakupa-1.0.0.apk` (**47.76 MB** / `50,077,369` bytes, kept uncommitted as a generated binary).

## License / Notes

All educational content is bundled locally inside `Source-Code/lib/data/` and persisted on-device with `shared_preferences`. No account, login, or backend server is required.
