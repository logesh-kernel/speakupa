import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/models/practice_recording.dart';
import 'package:rainwater_calculator/services/local_storage_service.dart';

void main() {
  test('LocalStorageService saves and restores settings, progress, and recordings', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = await LocalStorageService.create();

    final sampleRecording = PracticeRecording(
      id: 'rec_1',
      title: 'Take 1  •  30s Timer',
      path: 'fake://take1.m4a',
      durationSeconds: 28,
      targetSeconds: 30,
      fillerCount: 0,
      createdAt: DateTime(2026, 12, 31, 11, 0),
      confidenceRating: 4,
      note: 'Slow down on point 2',
    );

    await storage.saveDarkMode(true);
    await storage.saveCompletedLessons({1, 4, 7});
    await storage.saveQuizScores({1: 2, 4: 1});
    await storage.savePracticeSeconds(95);
    await storage.saveRecordings([sampleRecording]);

    // Simulate app close & reopen with a new LocalStorageService instance.
    final reopened = await LocalStorageService.create();
    final state = reopened.loadState();

    expect(state.isDarkMode, isTrue);
    expect(state.completedLessons, {1, 4, 7});
    expect(state.quizScores, {1: 2, 4: 1});
    expect(state.totalPracticeSeconds, 95);
    expect(state.recordings.length, 1);
    expect(state.recordings.first.title, 'Take 1  •  30s Timer');
    expect(state.recordings.first.fillerCount, 0);
    expect(state.recordings.first.confidenceRating, 4);
    expect(state.recordings.first.note, 'Slow down on point 2');
  });

  test('LocalStorageService falls back safely on corrupted JSON', () async {
    SharedPreferences.setMockInitialValues({
      LocalStorageService.keyQuizScores: '{not valid json',
      LocalStorageService.keyRecordings: '[broken',
    });

    final storage = await LocalStorageService.create();
    final state = storage.loadState();

    expect(state.quizScores, isEmpty);
    expect(state.recordings, isEmpty);
    expect(state.isDarkMode, isFalse);
  });

  testWidgets('SpeakUpApp restores persisted Dark Theme and completed lessons', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await LocalStorageService.create();
    await storage.saveDarkMode(true);
    await storage.saveCompletedLessons({1, 2});

    final hydrated = storage.loadState();
    await tester.pumpWidget(SpeakUpApp(storage: storage, initialState: hydrated));
    await tester.pumpAndSettle();

    expect(find.text('2 of 10 lessons completed'), findsOneWidget);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Dark appearance is on'), findsOneWidget);
    final switchWidget = tester.widget<Switch>(find.byType(Switch));
    expect(switchWidget.value, isTrue);
  });
}
