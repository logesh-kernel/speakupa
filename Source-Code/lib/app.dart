import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'screens/lessons_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/progress_screen.dart';
import 'theme/app_theme.dart';

class SpeakUpApp extends StatefulWidget {
  const SpeakUpApp({super.key});

  @override
  State<SpeakUpApp> createState() => _SpeakUpAppState();
}

class _SpeakUpAppState extends State<SpeakUpApp> {
  ThemeMode _themeMode = ThemeMode.light;
  int _selectedIndex = 0;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = _themeMode == ThemeMode.dark;

    final destinations = <Widget>[
      HomeScreen(
        isDarkMode: isDarkMode,
        onToggleTheme: _toggleTheme,
        onOpenLessons: () => _selectTab(1),
        onOpenPractice: () => _selectTab(2),
        onOpenProgress: () => _selectTab(3),
      ),
      const LessonsScreen(),
      const PracticeScreen(),
      const ProgressScreen(),
    ];

    return MaterialApp(
      title: 'SpeakUp — Public Speaking Coach',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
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
  }
}
