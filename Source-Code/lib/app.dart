import 'package:material_ui/material_ui.dart';

import 'core/lessons_data.dart';
import 'models/practice_recording.dart';
import 'screens/home_screen.dart';
import 'screens/lessons_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

class SpeakUpApp extends StatefulWidget {
  const SpeakUpApp({super.key});

  @override
  State<SpeakUpApp> createState() => _SpeakUpAppState();
}

class _SpeakUpAppState extends State<SpeakUpApp> {
  ThemeMode _themeMode = ThemeMode.light;
  int _selectedIndex = 0;
  final Set<int> _completedLessons = {};
  final Map<int, int> _quizScores = {};
  final List<PracticeRecording> _recordings = [];
  int _totalPracticeSeconds = 0;

  void _setDarkMode(bool enabled) {
    setState(() {
      _themeMode = enabled ? ThemeMode.dark : ThemeMode.light;
    });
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
      }
    });
  }

  void _recordQuizScore(int lessonNumber, int score) {
    setState(() {
      _quizScores[lessonNumber] = score;
    });
  }

  void _addPracticeSeconds(int seconds) {
    setState(() {
      _totalPracticeSeconds += seconds;
    });
  }

  void _addRecording(PracticeRecording recording) {
    setState(() {
      _recordings.insert(0, recording);
    });
  }

  void _deleteRecording(String id) {
    setState(() {
      _recordings.removeWhere((item) => item.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = _themeMode == ThemeMode.dark;
    final dividerColor = isDarkMode ? AppTheme.darkBorder : AppTheme.lightBorder;

    return MaterialApp(
      title: 'SpeakUp — Public Speaking Coach',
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
              onPracticeRecorded: _addPracticeSeconds,
              onRecordingAdded: _addRecording,
              onRecordingDeleted: _deleteRecording,
            ),
            ProgressScreen(
              completedLessons: _completedLessons,
              quizScores: _quizScores,
              recordings: _recordings,
              totalPracticeSeconds: _totalPracticeSeconds,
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
