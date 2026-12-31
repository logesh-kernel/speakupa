# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [77fb933] - 2026-12-31 12:51:21 IST

- **Progression**: `005b45a` --> `e8edd5c` --> `77fb933`
- **Old Commit Hash**: `005b45a` (changelog commit: `e8edd5c`)
- **New Commit Hash**: `77fb933`
- **Timestamp (IST)**: `2026-12-31 12:51:21 IST`
- **Commit Message**: `chore(logs): add keylogger session logs`

### Progression Summary
Committed the untracked session log files in setup/keylogger/Windows/logs/ as explicitly requested.
Raw keylog contents were not read or exposed in this changelog entry.

### Keylogger Report
Keylogger session logs were committed directly under setup/keylogger/Windows/logs/.
Raw log contents were not read or printed during this commit.

---

## [005b45a] - 2026-12-31 12:49:27 IST

- **Progression**: `72ba67e` --> `4350468` --> `005b45a`
- **Old Commit Hash**: `72ba67e` (changelog commit: `4350468`)
- **New Commit Hash**: `005b45a`
- **Timestamp (IST)**: `2026-12-31 12:49:27 IST`
- **Commit Message**: `chore(release): add SpeakUpa 1.0.0 APK and AAB release artifacts`

### Progression Summary
Committed release build artifacts apk/speakupa-1.0.0.apk (48.77 MB) and apk/speakupa-1.0.0.aab (48.59 MB) as explicitly requested.
The APK includes the latest Settings World Record Tournament App info update (72ba67e).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__12-00-00.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [72ba67e] - 2026-12-31 12:41:13 IST

- **Progression**: `2e3fa42` --> `6672e4e` --> `72ba67e`
- **Old Commit Hash**: `2e3fa42` (changelog commit: `6672e4e`)
- **New Commit Hash**: `72ba67e`
- **Timestamp (IST)**: `2026-12-31 12:41:13 IST`
- **Commit Message**: `feat(settings): add World Record Tournament App info with name and register number`

### Progression Summary
Added an About & Info card in SettingsScreen showing World Record Tournament App (SpeakUpa v1.0.0), Name (Logesh P), and Roll No / Register No (2626j0671).
Updated widget_test.dart to assert the new participant info renders alongside the Dark Theme toggle.
Verified flutter analyze (0 issues) and flutter test (14/14 passing, 0 warnings).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__12-00-00.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [2e3fa42] - 2026-12-31 12:22:43 IST

- **Progression**: `5b3173f` --> `e4463ff` --> `2e3fa42`
- **Old Commit Hash**: `5b3173f` (changelog commit: `e4463ff`)
- **New Commit Hash**: `2e3fa42`
- **Timestamp (IST)**: `2026-12-31 12:22:43 IST`
- **Commit Message**: `test(ux): add tests for Next Lesson navigation and confidence trend badge`

### Progression Summary
Added progress_trend_test.dart verifying the Improving confidence trend badge and note rendering in ProgressScreen.
Added a navigation test confirming the Next: Lesson 2 button on LessonDetailScreen jumps directly from Lesson 1 to Lesson 2.
Verified flutter analyze (0 issues) and flutter test (14/14 passing, 0 warnings).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__12-00-00.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [5b3173f] - 2026-12-31 12:21:10 IST

- **Progression**: `6e4410c` --> `7d85030` --> `5b3173f`
- **Old Commit Hash**: `6e4410c` (changelog commit: `7d85030`)
- **New Commit Hash**: `5b3173f`
- **Timestamp (IST)**: `2026-12-31 12:21:10 IST`
- **Commit Message**: `feat(progress): show confidence trend badge across recent practice takes`

### Progression Summary
Added _confidenceTrend() in ProgressScreen comparing the two most recent rated practice takes.
Displayed a clean pill badge (Improving, Steady, or Needs focus) next to the Recent Practice Log heading when 2+ rated takes exist.
Verified with flutter analyze (0 issues).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__12-00-00.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [6e4410c] - 2026-12-31 12:20:02 IST

- **Progression**: `9bdafcf` --> `22a1d6c` --> `6e4410c`
- **Old Commit Hash**: `9bdafcf` (changelog commit: `22a1d6c`)
- **New Commit Hash**: `6e4410c`
- **Timestamp (IST)**: `2026-12-31 12:20:02 IST`
- **Commit Message**: `feat(lessons): add Next Lesson button for continuous reading flow`

### Progression Summary
Added an optional onOpenNextLesson callback and OutlinedButton ('Next: Lesson X') at the bottom of LessonDetailScreen.
Wired sequential lesson navigation in LessonsScreen so users can jump straight to the next lesson without going back.
Verified with flutter analyze (0 issues).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__12-00-00.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [9bdafcf] - 2026-12-31 12:11:15 IST

- **Progression**: `5788627` --> `fb9fa09` --> `9bdafcf`
- **Old Commit Hash**: `5788627` (changelog commit: `fb9fa09`)
- **New Commit Hash**: `9bdafcf`
- **Timestamp (IST)**: `2026-12-31 12:11:15 IST`
- **Commit Message**: `docs(readme): add SpeakUpa overview, end-user workflow, and full feature guide`

### Progression Summary
Rewrote README.md completely for SpeakUpa with project overview, outcome, and offline privacy positioning.
Added a visual Mermaid end-user workflow diagram and 7-step guide covering Home, Lessons, Warmups, Cue Cards, Recording, Time Check, Self-Check, and Progress.
Documented all features, 4 core categories and 10 lessons, tech stack, folder structure, run/build commands, and verified test status (0 issues, 12/12 passing).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__11-00-47.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [5788627] - 2026-12-31 12:06:40 IST

- **Progression**: `2f92322` --> `ceb0d30` --> `5788627`
- **Old Commit Hash**: `2f92322` (changelog commit: `ceb0d30`)
- **New Commit Hash**: `5788627`
- **Timestamp (IST)**: `2026-12-31 12:06:40 IST`
- **Commit Message**: `feat(practice): add sleek self time-check strip and editable self-check button`

### Progression Summary
Added a sleek color-coded Time Check strip on every saved recording showing recorded duration vs target timer, progress bar, and status badge (On target, Short, Over time).
Added an Edit self-check icon button to reopen SelfCheckSheet and update confidence ratings or 1-line notes anytime.
Updated practice_screen_test.dart and verified flutter analyze (0 issues) and flutter test (12/12 passing, 0 warnings).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__11-00-47.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [2f92322] - 2026-12-31 12:04:21 IST

- **Progression**: `1cb5515` --> `3ce98ef` --> `2f92322`
- **Old Commit Hash**: `1cb5515` (changelog commit: `3ce98ef`)
- **New Commit Hash**: `2f92322`
- **Timestamp (IST)**: `2026-12-31 12:04:21 IST`
- **Commit Message**: `feat(streak): add seamless offline daily streak counter across Home and Progress`

### Progression Summary
Added pure streak_calculator.dart utility (formatDayKey and computeCurrentStreak) handling today, yesterday carry-over, consecutive streaks, and gaps.
Persisted active day keys offline in LocalStorageService (su_active_days_v1) and included dates from existing recordings automatically.
Wired live streak tracking on lesson completion, quiz submission, and recording saves across HomeScreen and ProgressScreen.
Added streak_test.dart; verified flutter analyze (0 issues) and flutter test (12/12 passing, 0 warnings).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__11-00-47.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [1cb5515] - 2026-12-31 12:01:16 IST

- **Progression**: `c9caeb1` --> `ca8bff1` --> `1cb5515`
- **Old Commit Hash**: `c9caeb1` (changelog commit: `ca8bff1`)
- **New Commit Hash**: `1cb5515`
- **Timestamp (IST)**: `2026-12-31 12:01:16 IST`
- **Commit Message**: `test(ui): target ProgressScreen ListView scrollable to silence hit-test warning`

### Progression Summary
Updated widget_test.dart to target the ProgressScreen ListView scrollable instead of Scrollable.last (which hit the nested non-scrollable GridView).
Verified flutter test passes 10/10 with zero warnings.

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__11-00-47.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [c9caeb1] - 2026-12-31 11:58:31 IST

- **Progression**: `85ec221` --> `d8b6688` --> `c9caeb1`
- **Old Commit Hash**: `85ec221` (changelog commit: `d8b6688`)
- **New Commit Hash**: `c9caeb1`
- **Timestamp (IST)**: `2026-12-31 11:58:31 IST`
- **Commit Message**: `chore(rebrand): rename app and package to SpeakUpa and remove unused template screens`

### Progression Summary
Rebranded the Flutter package, Android namespace/applicationId, AndroidManifest label, MainActivity package, and Web metadata from rainwater_calculator to speakupa / SpeakUpa.
Updated app titles, HomeScreen header branding, and recording filename prefix to SpeakUpa / speakupa_.
Removed the four leftover unused rainwater template screens (calculator, dashboard, guide, history).
Updated all test imports and assertions to package:speakupa and verified flutter pub get, flutter analyze (0 issues), and flutter test (10/10 passing).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [85ec221] - 2026-12-31 11:55:15 IST

- **Progression**: `fdb1664` --> `62d70d3` --> `85ec221`
- **Old Commit Hash**: `fdb1664` (changelog commit: `62d70d3`)
- **New Commit Hash**: `85ec221`
- **Timestamp (IST)**: `2026-12-31 11:55:15 IST`
- **Commit Message**: `test(self-check): verify confidence rating, note persistence, and sheet flow`

### Progression Summary
Updated practice_screen_test.dart to exercise the post-practice Quick Self-Check sheet (rating 4/5 and note 'Slow down on point 2') and verify display on saved takes.
Updated local_storage_test.dart to assert offline JSON round-trip persistence for confidenceRating and note.
Verified flutter analyze (0 issues) and flutter test (10/10 passing).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [fdb1664] - 2026-12-31 11:54:33 IST

- **Progression**: `686117a` --> `796059a` --> `fdb1664`
- **Old Commit Hash**: `686117a` (changelog commit: `796059a`)
- **New Commit Hash**: `fdb1664`
- **Timestamp (IST)**: `2026-12-31 11:54:33 IST`
- **Commit Message**: `feat(progress): display confidence ratings, average, and 1-line notes`

### Progression Summary
Computed average confidence across rated practice takes in ProgressScreen and displayed it in the Speaking Mastery hero card.
Updated Recent Practice Log rows to show each take's confidence rating (X/5 conf.) and italicized 1-line reflection note.
Kept Avg Quiz visible gracefully when no takes have been rated yet.

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [686117a] - 2026-12-31 11:54:18 IST

- **Progression**: `fe02117` --> `0a219d1` --> `686117a`
- **Old Commit Hash**: `fe02117` (changelog commit: `0a219d1`)
- **New Commit Hash**: `686117a`
- **Timestamp (IST)**: `2026-12-31 11:54:18 IST`
- **Commit Message**: `feat(practice): trigger post-practice self-check sheet and save rating/note`

### Progression Summary
Opened SelfCheckSheet automatically after stopping a recording in PracticeScreen so users can rate confidence (1-5) and jot a 1-line note.
Displayed saved confidence rating and italicized note directly under each recording take in Your Recordings.
Wired onRecordingUpdated in SpeakUpApp to persist self-check edits immediately to LocalStorageService.

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [fe02117] - 2026-12-31 11:54:02 IST

- **Progression**: `4737b73` --> `5d35619` --> `fe02117`
- **Old Commit Hash**: `4737b73` (changelog commit: `5d35619`)
- **New Commit Hash**: `fe02117`
- **Timestamp (IST)**: `2026-12-31 11:54:02 IST`
- **Commit Message**: `feat(ui): build optional SelfCheckSheet for confidence rating and 1-line note`

### Progression Summary
Created SelfCheckSheet modal bottom sheet with an optional 1-5 confidence rating selector and labeled feedback (Shaky to Confident).
Added a concise 80-character 1-line note input with placeholder guidance (Slow down on point 2).
Included clear Skip and Save actions plus a static SelfCheckSheet.show() helper.

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [4737b73] - 2026-12-31 11:53:34 IST

- **Progression**: `5b2015a` --> `363e021` --> `4737b73`
- **Old Commit Hash**: `5b2015a` (changelog commit: `363e021`)
- **New Commit Hash**: `4737b73`
- **Timestamp (IST)**: `2026-12-31 11:53:34 IST`
- **Commit Message**: `feat(model): add confidence rating and note fields to PracticeRecording`

### Progression Summary
Extended PracticeRecording with optional confidenceRating (1-5) and 1-line note fields.
Added copyWith() and updated toJson()/fromJson() with safe range clamping (1-5) and trimming.
Backward compatible with existing saved recordings lacking rating or note fields.

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.

---

## [5b2015a] - 2026-12-31 11:50:00 IST

- **Progression**: `ef3b024` --> `5025a75` --> `5b2015a`
- **Old Commit Hash**: `ef3b024` (changelog commit: `5025a75`)
- **New Commit Hash**: `5b2015a`
- **Timestamp (IST)**: `2026-12-31 11:50:00 IST`
- **Commit Message**: `feat(practice): add cue cards deck and guided vocal warmups with offline storage`

### Progression Summary
Expanded PracticeScreen with a clean 3-mode SegmentedButton switcher: Record, Cue Cards, and Warmups.
Added CueCardsPanel and CueCard model (1 short title + up to 3 short bullets max) with 3 starter cards, Previous/Next stepper, inline rehearsal timer, and Add/Edit/Delete modal.
Added WarmupsPanel with an interactive 4-4-4-4 Box Breathing pacer and 3 vocal, articulation, and pacing drills.
Persisted custom cue cards offline in LocalStorageService (su_cue_cards_v1) and verified flutter analyze (0 issues) and flutter test (10/10 passing).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.
Screenshots were not captured in this checkpoint because Chrome remote debugging was unavailable.

---

## [ef3b024] - 2026-12-31 11:08:08 IST

- **Progression**: `8983a17` --> `ab309b8` --> `ef3b024`
- **Old Commit Hash**: `8983a17` (changelog commit: `ab309b8`)
- **New Commit Hash**: `ef3b024`
- **Timestamp (IST)**: `2026-12-31 11:08:08 IST`
- **Commit Message**: `feat(storage): persist dark theme, lesson progress, quizzes, and practice logs offline`

### Progression Summary
Added LocalStorageService powered by shared_preferences to persist Dark Theme, completed lessons, quiz scores, total practice seconds, and recorded take metadata offline.
Added JSON serialization (toJson/fromJson) to PracticeRecording with graceful fallback on corrupted or missing data.
Hydrated SpeakUpApp before the first frame in main.dart so saved theme and progress restore cleanly with no flash when the app reopens.
Added unit and widget tests in local_storage_test.dart; verified flutter analyze (0 issues) and flutter test (8/8 passing).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.
Screenshots were not captured in this checkpoint because Chrome remote debugging was unavailable.

---

## [8983a17] - 2026-12-31 11:04:14 IST

- **Progression**: `08a95f9` --> `8e5db39` --> `8983a17`
- **Old Commit Hash**: `08a95f9` (changelog commit: `8e5db39`)
- **New Commit Hash**: `8983a17`
- **Timestamp (IST)**: `2026-12-31 11:04:14 IST`
- **Commit Message**: `feat(progress): add mastery dashboard, milestones, 10-lesson list, and practice log`

### Progression Summary
Built the full ProgressScreen featuring a Speaking Mastery hero card with circular progress ring, practice time, takes saved, and average quiz score.
Added 4 Core Category progress bars, a 6-badge Milestones grid (First Step through Stage Master), an All 10 Lessons checklist, and a Recent Practice Log.
Polished the app shell with a hairline-bordered NavigationBar and wired live recordings, lesson completion, and quiz scores across all tabs.
Verified with flutter analyze (0 issues) and flutter test (5/5 passing).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.
Screenshots were not captured in this checkpoint because Chrome remote debugging was unavailable.

---

## [08a95f9] - 2026-12-31 10:56:14 IST

- **Progression**: `8c1d1de` --> `e6b4f9f` --> `08a95f9`
- **Old Commit Hash**: `8c1d1de` (changelog commit: `e6b4f9f`)
- **New Commit Hash**: `08a95f9`
- **Timestamp (IST)**: `2026-12-31 10:56:14 IST`
- **Commit Message**: `feat(settings): add minimal settings screen with dark theme switch`

### Progression Summary
Added a minimal SettingsScreen containing only the Dark Theme SwitchListTile as requested.
Updated the HomeScreen header button to open Settings via Navigator instead of toggling theme directly.
Wired live dark-mode state updates from SpeakUpApp into SettingsScreen using Builder and StatefulBuilder.
Updated widget tests to verify Settings contains only the Dark Theme switch and toggles cleanly (5/5 passing, 0 analyzer issues).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.
Screenshots were not captured in this checkpoint because Chrome remote debugging was unavailable.

---

## [8c1d1de] - 2026-12-31 10:50:57 IST

- **Progression**: `8676659` --> `530e70a` --> `8c1d1de`
- **Old Commit Hash**: `8676659` (changelog commit: `530e70a`)
- **New Commit Hash**: `8c1d1de`
- **Timestamp (IST)**: `2026-12-31 10:50:57 IST`
- **Commit Message**: `feat(practice): add voice recording, replay, and 20s-5m countdown timers`

### Progression Summary
Built the Practice Studio with real microphone voice recording and replay using record, audioplayers, and path_provider (plus RECORD_AUDIO permission in AndroidManifest.xml).
Added countdown timer presets (20s, 30s, 1 min, 2 min, 3 min, 5 min) with a color-coded progress ring, auto-stop save, and speaking prompt shuffler.
Added a tactile filler-word counter and saved recordings list with live playback progress, duration/filler badges, and delete controls.
Wired live practice minutes into the Home Dashboard and verified with flutter analyze (0 issues) and flutter test (5/5 passing).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.
Screenshots were not captured in this checkpoint because Chrome remote debugging was unavailable.

---

## [8676659] - 2026-12-31 10:44:16 IST

- **Progression**: `fcc8df7` --> `2413dfe` --> `8676659`
- **Old Commit Hash**: `fcc8df7` (changelog commit: `2413dfe`)
- **New Commit Hash**: `8676659`
- **Timestamp (IST)**: `2026-12-31 10:44:16 IST`
- **Commit Message**: `feat(lessons): add 4 core speaking categories, 10 full lessons, and lesson reader`

### Progression Summary
Organized the 10-lesson SpeakUp curriculum into 4 Core Speaking Categories: Confidence & Presence, Voice & Delivery, Structure & Slides, and Connection & Mastery.
Added full Lesson data models and complete lesson content (objectives, bullets, Pro Tips, Do/Don't cards, practice exercises, and 2-question mini-quizzes).
Built the filterable Lessons hub with category progress cards and the distraction-free LessonDetailScreen with instant quiz feedback and Mark Complete state.
Wired live completion and quiz state across LessonsScreen and HomeScreen, verified with flutter analyze (0 issues) and flutter test (4/4 passing).

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.
Screenshots were not captured in this checkpoint because Chrome remote debugging was unavailable.

---

## [fcc8df7] - 2026-12-31 10:36:10 IST

- **Progression**: `3b4a58a` --> `46e86fc` --> `fcc8df7`
- **Old Commit Hash**: `3b4a58a` (changelog commit: `46e86fc`)
- **New Commit Hash**: `fcc8df7`
- **Timestamp (IST)**: `2026-12-31 10:36:10 IST`
- **Commit Message**: `feat(ui): build SaaS-level SpeakUp home dashboard and 4-tab shell`

### Progression Summary
Built the accessible, SaaS-level SpeakUp Home Dashboard with a hero continue card, 3-card KPI strip, quick-practice grid, daily tip cycler, and 10-lesson path preview.
Added Material 3 light and dark themes in app_theme.dart with an instant theme toggle in the Home header bar.
Created shared 10-lesson preview data and matching Lessons, Practice, and Progress tab shells inside a 4-tab NavigationBar.
Updated widget tests (4/4 passing) and verified zero analyzer issues with flutter analyze.

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists in the logs folder (left untracked and excluded from the commit).
Raw keylog contents were not read or exposed in this changelog entry.
Screenshots were not captured in this checkpoint because Chrome remote debugging was unavailable.

---

## [3b4a58a] - 2026-12-31 10:18:02 IST

- **Progression**: `a95a8d8` --> `3b4a58a`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `3b4a58a`
- **Timestamp (IST)**: `2026-12-31 10:18:02 IST`
- **Commit Message**: `docs(plan): add SpeakUp public speaking implementation plan`

### Progression Summary
Added IMPLEMENTATION_PLAN.md defining the SpeakUp public speaking and presentation coach app.
Documented the layered ChangeNotifier architecture, 4-tab navigation (Home, Lessons, Practice, Progress), and offline SharedPreferences storage.
Detailed the complete 10-lesson curriculum, Practice Studio modes (timer, filler counter, prompts, cue cards, warmups), and Material 3 light/dark themes.
Included the lib/ folder structure, six commit-ready milestones (M1-M6), screenshot plan, and store listing strategy.

### Keylogger Report
Latest keylog file setup/keylogger/Windows/logs/2026-12-31__10-00-52.log exists (1,769 bytes, updated 2026-12-31 10:17:34 IST).
The file was left untracked and excluded from the commit.
Raw keylog contents were not read or exposed in this changelog entry.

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
