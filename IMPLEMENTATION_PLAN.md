# Implementation Plan — Speakupa

## 1. Goal

**App Name:** Speakupa  
**Package ID:** `com.example.speakupa`  
**Working Folder:** `Source-Code/`

**Statement:** Limited opportunities to explore public speaking practice can slow learning and communication. Speakupa makes the topic easier to study with organized content, clear examples, and interactive practice.

**Outcome:** Users can review public speaking practice using clear examples, searchable content, and an actionable checklist plus an interactive impromptu speaking timer activity.

---

## 2. Screens & Navigation

Bottom navigation uses Material 3 `NavigationBar` with 4 primary destinations:

| Tab | Screen | Purpose |
|---|---|---|
| Learn | `LearnScreen` | Progress overview, daily quick tip, organized category cards, and topic browsing. |
| Examples | `ExamplesScreen` | Filterable library of clear speaking examples (Before vs. After comparisons). |
| Search | `SearchScreen` | Instant offline full-text search across topics, examples, and checklist tips. |
| Practice | `PracticeScreen` | Actionable grouped speaking checklist and an interactive Impromptu Timer activity. |

Pushed / secondary screens:
- `TopicDetailScreen` — Structured lesson, key takeaways, mini-exercise, bookmark & "Mark as Studied" toggles.
- `ExampleDetailScreen` — Context, Weak/Before vs. Strong/After comparison, "Why it works" breakdown, copy-to-clipboard, bookmark.
- `SettingsScreen` — Light/Dark/System theme toggle, bookmarked topics & examples list, reset progress option.

---

## 3. Data Model & Offline-First Persistence

All educational content is bundled locally inside `Source-Code/lib/data/` so the app works 100% offline with no login or backend required:

- **`Topic`** — `id`, `title`, `category`, `difficulty`, `readMinutes`, `summary`, `keyTakeaways`, `sections`, `miniExercise`
- **`SpeechExample`** — `id`, `title`, `category`, `difficulty`, `context`, `beforeText`, `afterText`, `whyItWorks`, `tags`
- **`ChecklistItem`** — `id`, `phase` (`Before`, `Opening`, `Delivery`, `Closing & Q&A`), `title`, `description`
- **`PracticePrompt`** — `id`, `prompt`, `category`, `suggestedSeconds`, `hint`

**Local Persistence (`shared_preferences`):**
- Studied topic IDs (`Set<String>`)
- Bookmarked topic IDs & example IDs (`Set<String>`)
- Checked checklist item IDs (`Set<String>`)
- Recent search queries (`List<String>`, capped at 8)
- Completed impromptu practice sessions (`int`)
- Theme mode preference (`system`, `light`, `dark`)

State management uses `ChangeNotifier` (`AppState`) with `ListenableBuilder` (zero heavy external state libraries needed).

---

## 4. Theme & Visual Design

- **Material 3** (`useMaterial3: true`) with full **Light** and **Dark** theme support.
- Palette: Deep Indigo primary (`#283593` / `#9FA8DA` dark), Warm Amber/Coral secondary (`#E65100` / `#FFB74D` dark), crisp tonal surfaces, rounded `16px` cards, clear typographic hierarchy for comfortable reading.

---

## 5. Folder Structure (`Source-Code/lib/`)

```text
Source-Code/lib/
  main.dart
  app.dart
  core/
    constants/
      app_constants.dart
    theme/
      app_theme.dart
  models/
    topic.dart
    speech_example.dart
    checklist_item.dart
    practice_prompt.dart
  data/
    seed_topics.dart
    seed_examples.dart
    seed_checklist.dart
    seed_prompts.dart
  services/
    storage_service.dart
  state/
    app_state.dart
  screens/
    home_shell.dart
    learn_screen.dart
    topic_detail_screen.dart
    examples_screen.dart
    example_detail_screen.dart
    search_screen.dart
    practice_screen.dart
    settings_screen.dart
  widgets/
    progress_summary_card.dart
    topic_card.dart
    example_card.dart
    comparison_box.dart
    impromptu_timer_card.dart
    empty_state.dart
```

---

## 6. Milestones

| Milestone | Deliverable | Screenshot |
|---|---|---|
| **M1** | Flutter project scaffold, M3 light/dark theme, models, seed data, `StorageService`, `AppState`, `HomeShell` with 4-tab nav. | `assets/screenshots/01-app-shell.png` |
| **M2** | `LearnScreen` (progress card, quick tip, categories, topic cards) + `TopicDetailScreen` (mark studied, bookmark). | `assets/screenshots/02-learn-screen.png` |
| **M3** | `ExamplesScreen` (filter chips by category/difficulty) + `ExampleDetailScreen` (Before vs. After comparison, copy text). | `assets/screenshots/03-examples-screen.png` |
| **M4** | `SearchScreen` (live offline search across topics/examples/checklist, category filters, recent searches). | `assets/screenshots/04-search-screen.png` |
| **M5** | `PracticeScreen` (grouped interactive checklist with progress & reset) + `ImpromptuTimerCard` (random prompts + countdown timer). | `assets/screenshots/05-practice-screen.png` |
| **M6** | `SettingsScreen` (theme switcher, saved bookmarks, reset progress), UI polish, widget & unit tests, final check. | `assets/screenshots/06-settings-polish.png` |

---

## 7. Verification Strategy

At every milestone:
- `flutter analyze` — must report **0 errors / 0 warnings**.
- `flutter test` — all unit and widget tests pass.
- Web preview screenshot (when running Chrome) saved to `assets/screenshots/NN-short-name.png`.

---

## 8. Risks & Open Questions

- **No Android device attached currently**: Release APK/AAB can still be compiled via `flutter build apk --release` / `appbundle --release`, and live previews can run on Chrome (`flutter run -d chrome --web-port=8080`).
- **Keylogger build**: `setup/keylogger/Windows/klog_main.exe` is already present in the template; status can be checked via `check.ps1` at Step 5.
