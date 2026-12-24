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
  - **Impromptu Speaking Timer** (12 prompts, 30s–120s countdown with live accessibility announcements and session counter)
  - 16-item **Speech Readiness Checklist** grouped by phase with progress bar and reset
- **Saved & Settings**
  - System / Light / Dark Material 3 theme toggle
  - Bookmarked topics and examples lists
  - **Copy Progress Summary** plain-text export and **Reset All Progress** confirmation dialog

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

## License / Notes

All educational content is bundled locally inside `Source-Code/lib/data/` and persisted on-device with `shared_preferences`. No account, login, or backend server is required.
