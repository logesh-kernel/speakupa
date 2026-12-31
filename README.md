# SpeakUpa — Public Speaking & Presentation Coach

> **Platform:** Android & Web (Flutter)  
> **Package ID:** `com.example.speakupa`  
> **Latest Release:** `v1.0.0` (source ready — `apk/`)  
> **Status:** Completed Prototype (100% Offline-First)

---

## Description

**SpeakUpa** is an offline-first public speaking and presentation coaching app built for students, professionals, and anyone who wants to speak clearly and calmly in front of others.

It replaces scattered notes and overwhelming advice with a **4-pillar, 10-lesson guided curriculum**, a hands-on **Practice Studio** (real voice recording & replay, `20s`–`5m` countdown timers, filler-word counter, presentation cue cards, and guided breathing warmups), and a clean **Progress Dashboard** that tracks milestones, quiz scores, confidence ratings, and daily speaking streaks.

Everything runs **100% offline on your device**—no account, no cloud audio uploads, and no ads—wrapped in a calm, accessible **Material 3** interface with light and dark themes designed for all ages.

---

## Outcome

- **Guided Mastery:** Learners progress smoothly through **4 core speaking categories** and **10 complete lessons**, each with plain-English steps, Do/Don't cards, practice exercises, and instant-feedback mini-quizzes.
- **Real Rehearsal Loop:** Users record real voice takes, replay them with live progress, check timing accuracy (`On target` / `Short` / `Over time`), track filler words, and log optional confidence ratings + 1-line notes.
- **Verified Quality:** Clean codebase passing `flutter analyze` (**0 issues**) and `flutter test` (**12/12 tests passing, 0 warnings**).

---

## End-User Workflow

```mermaid
flowchart LR
    A["Open SpeakUpa\n(Home Dashboard)"] --> B["Pick a Category\nor Start Next Lesson"]
    B --> C["Read Lesson +\nDo/Don't + Quiz"]
    C --> D["Open Practice Studio\n(Warmup / Cue Cards)"]
    D --> E["Record Voice Take\n(20s - 5m Timer + Fillers)"]
    E --> F["Replay & Time Check\n(On target / Short / Over)"]
    F --> G["Quick Self-Check\n(1-5 Confidence + Note)"]
    G --> H["Progress Dashboard\n(Streak, Badges & Log)"]
```

### How a User Improves Day by Day
1. **Start on Home:** See your **Continue Lesson** hero card, live **Lessons (`X/10`)**, **Practice Time**, and **Daily Streak** KPIs, plus a fresh **Tip of the Day** and quick shortcuts.
2. **Learn in 4 Core Categories (Lessons tab):** Tap one of the 4 pillars (*Confidence & Presence*, *Voice & Delivery*, *Structure & Slides*, *Connection & Mastery*) to focus, read a concise 4–7 minute lesson, answer the 2-question mini-quiz, and mark it complete.
3. **Prepare with Warmups & Cue Cards (Practice tab):** Calm nerves with the **4-4-4-4 Box Breathing** pacer and articulation drills, then step through clean **Cue Cards** (1 title + max 3 short bullets) with an inline rehearsal timer.
4. **Record, Replay & Time Check (Practice tab):** Pick a `20s`, `30s`, `1 min`, `2 min`, `3 min`, or `5 min` timer, tap **Record**, tap `+1` whenever you hear *"um / uh / like"*, stop & save, and immediately replay your voice. A color-coded **Time Check** strip shows whether your pace was **On target**, **Short**, or **Over time**.
5. **Reflect with Quick Self-Check:** Right after stopping a take (or anytime later via the **Edit self-check** icon), optionally rate your **confidence (1–5)** and jot a 1-line note such as *"Slow down on point 2"*.
6. **Track Improvement (Progress tab):** Review your circular mastery ring, per-category bars, 6 unlockable **Milestones**, **All 10 Lessons** checklist, **Average Confidence**, **Daily Streak**, and **Recent Practice Log**.
7. **Pick Your Comfort Theme (Settings):** Open the clean single-option **Settings** screen to toggle **Dark Theme**—saved instantly and restored on every launch.

---

## All Features

### 1. Home Dashboard
- **Continue Hero Card:** Shows the next recommended lesson, progress bar, **Start Lesson**, and **Quick Practice** buttons.
- **Live KPI Strip:** Real-time counts for **Lessons (`X/10`)**, **Practice (`X min`)**, and **Daily Streak (`X d`)**.
- **Quick Practice Shortcuts:** One-tap cards for *Speech Timer*, *Filler Counter*, *Cue Cards*, and *Warmups*.
- **Tip of the Day:** Cycles through 5 actionable public speaking tips.
- **10-Lesson Path Preview:** Quick jump to the first lessons and the full roadmap.

### 2. Organized 4 Core Categories & 10 Complete Lessons
| Core Category | Lessons |
| --- | --- |
| **Confidence & Presence** | 1. Overcoming Stage Fright · 2. Posture, Presence & Eye Contact |
| **Voice & Delivery** | 3. Vocal Clarity, Pace & Pauses · 4. Eliminating Filler Words · 5. Tone, Energy & Vocal Variety |
| **Structure & Slides** | 6. Structuring a Winning Speech · 7. Strong Openings & Closes · 8. Designing Clean, Neat Slides |
| **Connection & Mastery** | 9. Storytelling & Engagement · 10. Handling Q&A & Final Rehearsal |

Every lesson includes: objective, bullet sections, Pro Tip callout, **Do vs Don't** comparison cards, a **Try It Right Now** exercise, a **2-question mini-quiz** with explanations, **Practice This Skill** shortcut, and **Mark Lesson Complete**.

### 3. 3-Mode Practice Studio
- **Record Mode:**
  - Real microphone voice recording and replay (`record` + `audioplayers`)
  - Countdown timer presets: **`20s`**, **`30s`**, **`1 min`**, **`2 min`**, **`3 min`**, **`5 min`**
  - Color-coded progress ring (indigo → red recording → amber final 25% warning → teal done) with auto-stop save
  - Random speaking prompts with one-tap timer matching
  - Tactile **Filler-Word Counter** (`+1` / `-1` undo) saved per take
  - Sleek **Self Time Check** strip (`MM:SS / MM:SS` + **On target / Short / Over time** badge)
  - Optional **Quick Self-Check** (1–5 confidence rating + 1-line note), editable anytime
- **Cue Cards Mode:**
  - Clean presentation talking-point cards (**1 title + up to 3 short bullets max**)
  - 3 starter cards (*Opening Hook*, *Core Point & Example*, *Memorable Close*)
  - **Previous / Next Card** stepper, deck jump list, inline rehearsal timer, and Add/Edit/Delete modal
- **Warmups Mode:**
  - Interactive **4-4-4-4 Box Breathing** pacer (`Inhale → Hold → Exhale → Hold`)
  - 3 vocal, articulation, and pacing drills (*Crisp Consonants*, *Lip & Jaw Loosen*, *Power Pause Drill*)

### 4. Progress & Milestones Dashboard
- **Speaking Mastery Hero Card:** Circular progress ring, completed lessons, unlocked milestones, streak, practice time, takes saved, and average confidence/quiz score.
- **4 Core Category Progress Bars:** Individual completion ratios for every pillar.
- **6 Milestone Badges:** *First Step*, *Voice Ready*, *Clean Delivery* (0 fillers), *Quiz Ace* (100%), *Halfway Pro* (5/10), and *Stage Master* (10/10).
- **All 10 Lessons Checklist:** Live completion checkmarks and quiz score badges.
- **Recent Practice Log:** Duration, filler count, confidence rating, and italicized 1-line notes for every take.

### 5. Offline Storage & Minimal Settings
- **Automatic Local Persistence (`shared_preferences`):** Saves Dark Theme, completed lessons, quiz scores, total practice seconds, recordings log (with ratings & notes), custom cue cards, and active streak days—restored before the first frame with zero theme flash.
- **Seamless Daily Streak Counter:** Counts consecutive active days ending today, carries over cleanly from yesterday, and updates on lesson completion, quiz submission, or saved recordings.
- **Minimal Settings Screen:** Contains **only** the **Dark Theme** switcher—clean, focused, and zero clutter.

---

## Technology Used

| Category | Technology / Tool |
| --- | --- |
| **Framework & Language** | Flutter `3.50.3`, Dart `3.14.3` |
| **UI & Design** | Material 3 (`material_ui: ^1.14.0`, light + dark themes, responsive layout) |
| **Audio Recording & Replay** | `record: ^7.2.0`, `audioplayers: ^6.8.1`, `path_provider: ^2.1.7` |
| **Offline Persistence** | `shared_preferences: ^2.5.3` (JSON stores with corrupt-data fallback) |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` two-commit workflow) |

---

## Project Structure

```text
.
├── Source-Code/                    # Flutter application (package: speakupa)
│   ├── lib/
│   │   ├── core/                   # 10-lesson data, prompts, warmups, streak calculator
│   │   ├── models/                 # Lesson, PracticeRecording, CueCard, preview data
│   │   ├── screens/                # Home, Lessons, LessonDetail, Practice, Progress, Settings
│   │   ├── services/               # LocalStorageService & VoiceRecorderService
│   │   ├── theme/                  # Material 3 light & dark themes
│   │   └── widgets/                # CueCardsPanel, WarmupsPanel, SelfCheckSheet
│   ├── test/                       # Unit & widget tests (12/12 passing)
│   ├── android/                    # Android project (com.example.speakupa, RECORD_AUDIO)
│   └── web/                        # Web project (SpeakUpa)
├── apk/                            # Release APK / AAB output directory
├── assets/screenshots/             # Development screenshots
├── .agents/                        # Commit progression changelog builder skill
├── setup/                          # Setup scripts & agent workflow docs
├── CHANGELOG.md                    # Two-commit progression history
├── IMPLEMENTATION_PLAN.md          # SpeakUpa architecture & 6-milestone plan
└── README.md                       # Project overview, workflow & feature guide
```

---

## Getting Started (How to Run)

### Prerequisites
- Flutter SDK (`3.50.x` or compatible stable)
- Android Studio / Android SDK (for Android builds)
- Git

### Run Locally
```bash
cd Source-Code
flutter pub get

# Web preview
flutter run -d web-server --web-hostname=127.0.0.1 --web-port=8080

# Connected Android device / emulator
flutter run
```

### Build Release Artifacts
```bash
cd Source-Code
flutter build apk --release
flutter build appbundle --release
```

---

## Testing & Verification

| Check | Command | Result |
| --- | --- | --- |
| Static Analysis | `flutter analyze` | **PASS** — `No issues found!` |
| Unit & Widget Tests | `flutter test` | **PASS** — `12/12 tests passed (0 warnings)` |

---

## Privacy & Limitations

- **Privacy:** 100% local storage on device. No sign-in, no analytics tracking, and no cloud audio uploads.
- **Current Scope:** On Web, recorded audio playback URLs live for the browser session (metadata, ratings, notes, and progress persist offline). On Android/desktop, `.m4a` files are stored locally in the app documents directory.

---

## Changelog

Every feature and fix is tracked using a two-commit progression workflow.  
View the full history in [CHANGELOG.md](CHANGELOG.md).
