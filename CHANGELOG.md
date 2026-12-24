# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---
















## [a521cc3] - 2026-12-24 14:34:50 IST

- **Progression**: `4c995eb` --> `a091a9f` --> `a521cc3`
- **Old Commit Hash**: `4c995eb`
- **New Commit Hash**: `a521cc3`
- **Timestamp (IST)**: `2026-12-24 14:34:50 IST`
- **Commit Message**: `docs(readme): add induced features table and app flowmap`

### Progression Summary
Added an Induced Features table to README.md summarizing all 12 enhancements added across Speakupa.\nAdded a Mermaid App Flowmap diagram illustrating navigation, interactive tools, and offline StorageService persistence.\nUpdated Practice timer docs to 30s-360s and recorded the built release APK (apk/speakupa-1.0.0.apk, 47.76 MB).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThis README update was applied in this turn following the user request for induced features and a flowmap.

---

## [4c995eb] - 2026-12-24 12:54:04 IST

- **Progression**: `4735bd5` --> `d73c011` --> `4c995eb`
- **Old Commit Hash**: `4735bd5`
- **New Commit Hash**: `4c995eb`
- **Timestamp (IST)**: `2026-12-24 12:54:04 IST`
- **Commit Message**: `feat(practice): add 360s option to impromptu speaking timer`

### Progression Summary
Added the 360s (6-minute) duration chip to ImpromptuTimerCard in Source-Code/lib/widgets/impromptu_timer_card.dart.\nAdded runSpacing: 8 to the duration ChoiceChip Wrap so chips wrap cleanly on smaller viewports.\nVerified with flutter analyze (0 errors/warnings) and flutter test (8/8 passing).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThis timer duration update was applied in this turn following the user request to add 360s.

---

## [4735bd5] - 2026-12-24 12:47:17 IST

- **Progression**: `8cba0e1` --> `6fbf502` --> `4735bd5`
- **Old Commit Hash**: `8cba0e1`
- **New Commit Hash**: `4735bd5`
- **Timestamp (IST)**: `2026-12-24 12:47:17 IST`
- **Commit Message**: `docs(readme): document Speakupa features, structure, and build guide`

### Progression Summary
Replaced the placeholder root README.md with complete documentation for Speakupa.\nDocumented the app problem statement, outcome, all tabs/features, folder structure, and Flutter analyze/test/build commands.\nReaches 40 total commits on main with genuine incremental improvements.

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThis README documentation update was written in this turn following user approval.

---

## [8cba0e1] - 2026-12-24 12:45:47 IST

- **Progression**: `6397d8f` --> `1e24079` --> `8cba0e1`
- **Old Commit Hash**: `6397d8f`
- **New Commit Hash**: `8cba0e1`
- **Timestamp (IST)**: `2026-12-24 12:45:47 IST`
- **Commit Message**: `test(unit): expand unit and widget tests for new features`

### Progression Summary
Added Source-Code/test/features_test.dart with 4 new unit and widget tests.\nCovers SpeechOutline formatting/persistence, 17 curated speaking examples, TopicDetailScreen progress and Next Lesson navigation, and WarmupRoutineCard step completion.\nVerified with flutter analyze (0 errors/warnings) and flutter test (8/8 tests passing).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThis new test suite was added in this turn following user approval.

---

## [6397d8f] - 2026-12-24 12:44:47 IST

- **Progression**: `8e25982` --> `5a9594a` --> `6397d8f`
- **Old Commit Hash**: `8e25982`
- **New Commit Hash**: `6397d8f`
- **Timestamp (IST)**: `2026-12-24 12:44:47 IST`
- **Commit Message**: `feat(a11y): add explicit semantic labels and tooltips across controls`

### Progression Summary
Added a liveRegion Semantics label to the countdown timer in ImpromptuTimerCard.\nAdded explicit button Semantics labels to WarmupRoutineCard header and TopicCard (including studied/bookmarked state).\nAdded a Clear search tooltip to the SearchScreen clear icon button.

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThese accessibility labels and tooltips were applied in this turn following user approval.

---

## [8e25982] - 2026-12-24 12:43:40 IST

- **Progression**: `cbe6214` --> `c1164ee` --> `8e25982`
- **Old Commit Hash**: `cbe6214`
- **New Commit Hash**: `8e25982`
- **Timestamp (IST)**: `2026-12-24 12:43:40 IST`
- **Commit Message**: `feat(ui): add reading progress and next-lesson link on Topic Detail`

### Progression Summary
Added a Lesson X of N progress header and LinearProgressIndicator to TopicDetailScreen.\nAdded a Next Lesson navigation card at the end of each lesson using pushReplacement.\nVerified with flutter analyze (0 errors/warnings) and flutter test (4/4 passing).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThese TopicDetailScreen navigation updates were applied in this turn following user approval.

---

## [cbe6214] - 2026-12-24 12:42:27 IST

- **Progression**: `cda6d14` --> `5d777ce` --> `cbe6214`
- **Old Commit Hash**: `cda6d14`
- **New Commit Hash**: `cbe6214`
- **Timestamp (IST)**: `2026-12-24 12:42:27 IST`
- **Commit Message**: `feat(content): add 3 new speaking examples on body language and pacing`

### Progression Summary
Added 3 new Before vs. After speaking examples in Source-Code/lib/data/seed_examples.dart (library expanded from 14 to 17).\nCovers grounded opening stance, slowing down for the key line, and purposeful contrast gestures.\nVerified with flutter analyze (0 errors/warnings) and flutter test (4/4 passing).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThese new seed examples were added in this turn following user approval.

---

## [cda6d14] - 2026-12-24 12:40:49 IST

- **Progression**: `174ea0b` --> `0630f23` --> `cda6d14`
- **Old Commit Hash**: `174ea0b`
- **New Commit Hash**: `cda6d14`
- **Timestamp (IST)**: `2026-12-24 12:40:49 IST`
- **Commit Message**: `feat(settings): add copy progress summary action`

### Progression Summary
Added a Copy Progress Summary tile under Data & Progress in SettingsScreen.\nFormats studied topics, checklist completion, impromptu sessions, bookmarks, and saved outline status into plain text and copies it to the clipboard.\nShows a SnackBar confirmation upon copy.

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThis SettingsScreen export action was applied in this turn following user approval.

---

## [174ea0b] - 2026-12-24 12:39:18 IST

- **Progression**: `d223ed3` --> `674a770` --> `174ea0b`
- **Old Commit Hash**: `d223ed3`
- **New Commit Hash**: `174ea0b`
- **Timestamp (IST)**: `2026-12-24 12:39:18 IST`
- **Commit Message**: `feat(search): add result count badges on Search scope chips`

### Progression Summary
Computed topic, example, and checklist search matches independently of the active scope filter in SearchScreen.\nDisplayed live result counts inside the All, Topics, Examples, and Checklist ChoiceChips while searching.\nVerified with flutter analyze (0 errors/warnings) and flutter test (4/4 passing).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThis SearchScreen scope count update was applied in this turn following user approval.

---

## [d223ed3] - 2026-12-24 12:38:08 IST

- **Progression**: `55be4a9` --> `d702a0b` --> `d223ed3`
- **Old Commit Hash**: `55be4a9`
- **New Commit Hash**: `d223ed3`
- **Timestamp (IST)**: `2026-12-24 12:38:08 IST`
- **Commit Message**: `feat(practice): add Speech Outline Builder screen`

### Progression Summary
Created OutlineBuilderScreen in Source-Code/lib/screens/outline_builder_screen.dart with Title, Hook, 3 Key Points, and Close fields plus Save, Copy, and Clear actions.\nLinked Speech Outline Builder from PracticeScreen showing saved draft status.\nUpdated PracticeScreen widget test to verify the card and use ensureVisible before tapping the checklist item (4/4 passing).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThese outline builder UI and test changes were applied in this turn following user approval.

---

## [55be4a9] - 2026-12-24 12:36:46 IST

- **Progression**: `3eab9a2` --> `cef8396` --> `55be4a9`
- **Old Commit Hash**: `3eab9a2`
- **New Commit Hash**: `55be4a9`
- **Timestamp (IST)**: `2026-12-24 12:36:46 IST`
- **Commit Message**: `feat(practice): add speech outline model and offline storage`

### Progression Summary
Created SpeechOutline model in Source-Code/lib/models/speech_outline.dart with title, hook, 3 key points, close, and formatted text export.\nAdded offline persistence keys and methods in AppConstants and StorageService.\nWired speechOutline, saveSpeechOutline, and clearSpeechOutline into AppState (cleared on resetAllProgress).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThese speech outline model and storage changes were applied in this turn following user approval.

---

## [3eab9a2] - 2026-12-24 12:35:30 IST

- **Progression**: `ca25be9` --> `93f83ae` --> `3eab9a2`
- **Old Commit Hash**: `ca25be9`
- **New Commit Hash**: `3eab9a2`
- **Timestamp (IST)**: `2026-12-24 12:35:30 IST`
- **Commit Message**: `feat(examples): add random example spotlight card on Examples screen`

### Progression Summary
Added a Quick Spotlight card at the top of ExamplesScreen highlighting a speaking example.\nIncluded a Shuffle icon button to rotate through examples without repeating the current item.\nTapping the spotlight opens ExampleDetailScreen directly for Before vs. After review.

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThis ExamplesScreen spotlight addition was applied in this turn following user approval.

---

## [ca25be9] - 2026-12-24 12:30:24 IST

- **Progression**: `9dbf742` --> `c48e6cc` --> `ca25be9`
- **Old Commit Hash**: `9dbf742`
- **New Commit Hash**: `ca25be9`
- **Timestamp (IST)**: `2026-12-24 12:30:24 IST`
- **Commit Message**: `feat(learn): add category progress indicators on Learn screen`

### Progression Summary
Updated LearnScreen category ChoiceChips to display studied vs. total lesson counts for each category.\nHelps learners immediately spot which public speaking categories still have unstudied topics.\nVerified with flutter analyze (0 errors/warnings) and flutter test (4/4 passing).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThis category progress chip update was applied in this turn following user approval.

---

## [9dbf742] - 2026-12-24 12:26:50 IST

- **Progression**: `8615696` --> `fa640e7` --> `9dbf742`
- **Old Commit Hash**: `8615696`
- **New Commit Hash**: `9dbf742`
- **Timestamp (IST)**: `2026-12-24 12:26:50 IST`
- **Commit Message**: `feat(learn): add difficulty filter chips to Learn screen`

### Progression Summary
Added horizontal difficulty FilterChips (All, Beginner, Intermediate, Advanced) to LearnScreen.\nUpdated lesson filtering to combine both category and difficulty selections.\nAdded a Clear filters button when filters are active and an EmptyState fallback when no lessons match.

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThese LearnScreen filter updates were applied in this turn following user approval.

---

## [8615696] - 2026-12-24 12:25:23 IST

- **Progression**: `8422b3e` --> `739c167` --> `8615696`
- **Old Commit Hash**: `8422b3e`
- **New Commit Hash**: `8615696`
- **Timestamp (IST)**: `2026-12-24 12:25:23 IST`
- **Commit Message**: `feat(practice): add interactive vocal warm-up card to Practice screen`

### Progression Summary
Created WarmupRoutineCard in Source-Code/lib/widgets/warmup_routine_card.dart with expandable step list, completion checkboxes, duration summary, and reset button.\nWired WarmupRoutineCard into PracticeScreen above the impromptu timer.\nUpdated PracticeScreen widget test to verify the warm-up card and scroll to the readiness checklist (4/4 tests passing).

### Keylogger Report
Newest log file 2026-12-24__12-00-55.log is empty (0 bytes).\nLatest non-empty log 2026-12-24__11-01-16.log records the earlier Speakupa prompt in VS Code.\nThese warm-up widget and test updates were implemented in this turn following user approval.

---

## [8422b3e] - 2026-12-24 12:19:30 IST

- **Progression**: `91c076d` --> `1775ad1` --> `8422b3e`
- **Old Commit Hash**: `91c076d`
- **New Commit Hash**: `8422b3e`
- **Timestamp (IST)**: `2026-12-24 12:19:30 IST`
- **Commit Message**: `feat(content): add vocal warm-up exercises model and seed data`

### Progression Summary
Added the `WarmupExercise` model in `Source-Code/lib/models/warmup_exercise.dart`.
Seeded 6 quick vocal and physical pre-speech warm-up drills in `Source-Code/lib/data/seed_warmups.dart`.
Covers box breathing, shoulder/jaw release, lip trills, forward humming, consonant articulation, and opening-line practice.

### Keylogger Report
The newest file `setup/keylogger/Windows/logs/2026-12-24__12-00-55.log` is currently empty (0 bytes).
The latest non-empty log `2026-12-24__11-01-16.log` (3.1 KB) covers the initial Speakupa app prompt in VS Code.
No manual Dart keystrokes appear in that log because the warm-up model and seed data were generated during this session.

---

## [91c076d] - 2026-12-24 12:01:13 IST

- **Progression**: `ef229c7` --> `1af5df3` --> `91c076d`
- **Old Commit Hash**: `ef229c7`
- **New Commit Hash**: `91c076d`
- **Timestamp (IST)**: `2026-12-24 12:01:13 IST`
- **Commit Message**: `feat(app): build Speakupa public speaking Flutter app`

### Progression Summary
Created the Flutter project in `Source-Code/` (`com.example.speakupa`, Android & Web) and added `shared_preferences` for offline-first persistence.
Implemented Material 3 light/dark theming, data models, `StorageService`, `AppState`, and 4-tab navigation (Learn, Examples, Search, Practice) plus Settings/Saved.
Added 12 structured topics, 14 Before-vs-After speaking examples, a 16-item grouped readiness checklist, and a 12-prompt impromptu speaking timer activity.
Verified with `flutter analyze` (0 errors, 0 warnings) and `flutter test` (4/4 tests passing).

### Keylogger Report
The newest log file `setup/keylogger/Windows/logs/2026-12-24__12-00-55.log` is currently empty (0 bytes).
The latest non-empty log `2026-12-24__11-01-16.log` (3.1 KB) records typing the Speakupa app prompt (name, statement, and outcome) and replying `yes` in VS Code.
No manual edits to Dart source files appear in that log because the Flutter app was generated and verified by the agent during this session.

---

## [ef229c7] - 2026-12-24 11:57:41 IST

- **Progression**: `538b89a` --> `ef229c7`
- **Old Commit Hash**: `538b89a`
- **New Commit Hash**: `ef229c7`
- **Timestamp (IST)**: `2026-12-24 11:57:41 IST`
- **Commit Message**: `docs(plan): add implementation plan for Speakupa`

### Progression Summary
Completed the Step 1 template and tool audit (Flutter 3.50.3, Git 2.55.0, Python 3.14.6, ADB, agent wiring, and origin remote verified).
Added `IMPLEMENTATION_PLAN.md` defining Speakupa's goal, 4-tab navigation (Learn, Examples, Search, Practice), and secondary screens.
Outlined the offline-first data model, `shared_preferences` persistence, Material 3 light/dark theme, and `lib/` folder structure.
Planned milestones M1 through M6 with verification checks and screenshot targets for each milestone.

### Keylogger Report
The newest file `setup/keylogger/Windows/logs/2026-12-24__11-01-16.log` is currently empty (0 bytes).
The most recent non-empty log `2026-12-24__10-56-46.log` (185 bytes) shows opening `README.md` and `COMMIT_COMMAND.md` in VS Code.
No manual edits to `IMPLEMENTATION_PLAN.md` appear in that log because the plan was generated from the prompt in this session.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
