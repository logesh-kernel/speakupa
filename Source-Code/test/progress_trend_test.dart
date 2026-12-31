import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:speakupa/app.dart';
import 'package:speakupa/models/practice_recording.dart';
import 'package:speakupa/screens/progress_screen.dart';
import 'package:speakupa/theme/app_theme.dart';

void main() {
  testWidgets('ProgressScreen shows Improving badge when latest rated take rises', (tester) async {
    final recordings = [
      PracticeRecording(
        id: 'rec_2',
        title: 'Take 2  •  30s Timer',
        path: 'fake://2.m4a',
        durationSeconds: 30,
        targetSeconds: 30,
        fillerCount: 0,
        createdAt: DateTime(2026, 12, 31, 12, 10),
        confidenceRating: 5,
        note: 'Much calmer opening',
      ),
      PracticeRecording(
        id: 'rec_1',
        title: 'Take 1  •  30s Timer',
        path: 'fake://1.m4a',
        durationSeconds: 26,
        targetSeconds: 30,
        fillerCount: 2,
        createdAt: DateTime(2026, 12, 31, 12, 0),
        confidenceRating: 3,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: ProgressScreen(
            completedLessons: const {1},
            quizScores: const {1: 2},
            recordings: recordings,
            totalPracticeSeconds: 56,
            streakDays: 1,
            onOpenLessons: () {},
            onOpenPractice: () {},
          ),
        ),
      ),
    );

    final listScrollable = find.descendant(
      of: find.byType(ListView).first,
      matching: find.byType(Scrollable),
    ).first;
    await tester.scrollUntilVisible(
      find.text('Improving'),
      350,
      scrollable: listScrollable,
    );
    expect(find.text('Improving'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('"Much calmer opening"'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('"Much calmer opening"'), findsOneWidget);
  });

  testWidgets('LessonDetailScreen Next Lesson button navigates directly to next lesson', (tester) async {
    await tester.pumpWidget(const SpeakUpApp());

    await tester.tap(find.widgetWithText(NavigationDestination, 'Lessons'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Overcoming Stage Fright'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Overcoming Stage Fright'));
    await tester.pumpAndSettle();

    expect(find.text('Lesson 1 of 10'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Next: Lesson 2'),
      350,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Next: Lesson 2'));
    await tester.pumpAndSettle();

    expect(find.text('Lesson 2 of 10'), findsOneWidget);
    expect(find.text('Posture, Presence & Eye Contact'), findsOneWidget);
  });
}
