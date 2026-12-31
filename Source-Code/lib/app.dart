import 'package:material_ui/material_ui.dart';

import 'core/lessons_data.dart';
import 'core/streak_calculator.dart';
import 'models/cue_card.dart';
import 'models/practice_recording.dart';
import 'screens/home_screen.dart';
import 'screens/lessons_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/settings_screen.dart';
import 'services/local_storage_service.dart';
import 'theme/app_theme.dart';

class SpeakUpApp extends StatefulWidget {
  const SpeakUpApp({
    super.key,
    this.storage,
    this.initialState = const PersistedAppState(),
  });

  final LocalStorageService? storage;
  final PersistedAppState initialState;

  @override
  State<SpeakUpApp> createState() => _SpeakUpAppState();
}

class _SpeakUpAppState extends State<SpeakUpApp> {
  late ThemeMode _themeMode;
  int _selectedIndex = 0;
  late Set<int> _completedLessons;
  late Map<int, int> _quizScores;
  late List<PracticeRecording> _recordings;
  late List<CueCard> _cueCards;
  late Set<String> _activeDayKeys;
  late int _totalPracticeSeconds;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialState;
    _themeMode = initial.isDarkMode ? ThemeMode.dark : ThemeMode.light;
    _completedLessons = Set<int>.from(initial.completedLessons);
    _quizScores = Map<int, int>.from(initial.quizScores);
    _recordings = List<PracticeRecording>.from(initial.recordings);
    _cueCards = List<CueCard>.from(initial.cueCards ?? kStarterCueCards);
    _activeDayKeys = Set<String>.from(initial.activeDayKeys);
    // Include days from any previously persisted recordings seamlessly.
    for (final rec in _recordings) {
      _activeDayKeys.add(formatDayKey(rec.createdAt));
    }
    _totalPracticeSeconds = initial.totalPracticeSeconds;
  }

  void _recordTodayActivity() {
    final todayKey = formatDayKey(DateTime.now());
    if (_activeDayKeys.add(todayKey)) {
      widget.storage?.saveActiveDays(_activeDayKeys);
    }
  }

  void _setDarkMode(bool enabled) {
    setState(() {
      _themeMode = enabled ? ThemeMode.dark : ThemeMode.light;
    });
    widget.storage?.saveDarkMode(enabled);
  }

  void _openSettings(BuildContext navContext) {
    Navigator.of(navContext).push(
      MaterialPageRoute<void>(
        builder: (_) => StatefulBuilder(
          builder: (context, setRouteState) {
            final dark = _themeMode == ThemeMode.dark;
            return SettingsScreen(
              isDarkMode: dark,
              onToggleDarkMode: (enabled) {
                _setDarkMode(enabled);
                setRouteState(() {});
              },
            );
          },
        ),
      ),
    );
  }

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _toggleLessonComplete(int lessonNumber) {
    setState(() {
      if (_completedLessons.contains(lessonNumber)) {
        _completedLessons.remove(lessonNumber);
      } else {
        _completedLessons.add(lessonNumber);
        _recordTodayActivity();
      }
    });
    widget.storage?.saveCompletedLessons(_completedLessons);
  }

  void _recordQuizScore(int lessonNumber, int score) {
    setState(() {
      _quizScores[lessonNumber] = score;
      _recordTodayActivity();
    });
    widget.storage?.saveQuizScores(_quizScores);
  }

  void _addPracticeSeconds(int seconds) {
    setState(() {
      _totalPracticeSeconds += seconds;
      _recordTodayActivity();
    });
    widget.storage?.savePracticeSeconds(_totalPracticeSeconds);
  }

  void _addRecording(PracticeRecording recording) {
    setState(() {
      _recordings.insert(0, recording);
      _activeDayKeys.add(formatDayKey(recording.createdAt));
    });
    widget.storage?.saveRecordings(_recordings);
    widget.storage?.saveActiveDays(_activeDayKeys);
  }

  void _updateRecording(PracticeRecording updated) {
    setState(() {
      final idx = _recordings.indexWhere((item) => item.id == updated.id);
      if (idx != -1) _recordings[idx] = updated;
    });
    widget.storage?.saveRecordings(_recordings);
  }

  void _deleteRecording(String id) {
    setState(() {
      _recordings.removeWhere((item) => item.id == id);
    });
    widget.storage?.saveRecordings(_recordings);
  }

  void _updateCueCards(List<CueCard> cards) {
    setState(() {
      _cueCards = cards;
    });
    widget.storage?.saveCueCards(cards);
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = _themeMode == ThemeMode.dark;
    final dividerColor = isDarkMode ? AppTheme.darkBorder : AppTheme.lightBorder;
    final streakDays = computeCurrentStreak(_activeDayKeys);

    return MaterialApp(
      title: 'SpeakUpa — Public Speaking Coach',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Builder(
        builder: (navContext) {
          final destinations = <Widget>[
            HomeScreen(
              isDarkMode: isDarkMode,
              completedLessonsCount: _completedLessons.length,
              totalLessonsCount: kAllLessons.length,
              practiceMinutes: (_totalPracticeSeconds / 60).ceil(),
              streakDays: streakDays,
              onOpenSettings: () => _openSettings(navContext),
              onOpenLessons: () => _selectTab(1),
              onOpenPractice: () => _selectTab(2),
              onOpenProgress: () => _selectTab(3),
            ),
            LessonsScreen(
              completedLessons: _completedLessons,
              quizScores: _quizScores,
              onToggleComplete: _toggleLessonComplete,
              onQuizSubmitted: _recordQuizScore,
              onOpenPractice: () => _selectTab(2),
            ),
            PracticeScreen(
              initialRecordings: widget.initialState.recordings,
              initialCueCards: _cueCards,
              onPracticeRecorded: _addPracticeSeconds,
              onRecordingAdded: _addRecording,
              onRecordingUpdated: _updateRecording,
              onRecordingDeleted: _deleteRecording,
              onCueCardsChanged: _updateCueCards,
            ),
            ProgressScreen(
              completedLessons: _completedLessons,
              quizScores: _quizScores,
              recordings: _recordings,
              totalPracticeSeconds: _totalPracticeSeconds,
              streakDays: streakDays,
              onOpenLessons: () => _selectTab(1),
              onOpenPractice: () => _selectTab(2),
            ),
          ];

          return Scaffold(
            body: IndexedStack(index: _selectedIndex, children: destinations),
            bottomNavigationBar: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: dividerColor, width: 1)),
              ),
              child: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: _selectTab,
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.menu_book_outlined),
                    selectedIcon: Icon(Icons.menu_book_rounded),
                    label: 'Lessons',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.mic_outlined),
                    selectedIcon: Icon(Icons.mic_rounded),
                    label: 'Practice',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.insights_outlined),
                    selectedIcon: Icon(Icons.insights_rounded),
                    label: 'Progress',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
