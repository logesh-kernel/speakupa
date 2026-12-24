import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speakupa/app.dart';
import 'package:speakupa/services/storage_service.dart';
import 'package:speakupa/state/app_state.dart';

Future<AppState> _createTestState() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  return AppState(StorageService(prefs));
}

void main() {
  testWidgets('Renders Speakupa home screen and bottom navigation tabs', (
    tester,
  ) async {
    final appState = await _createTestState();
    await tester.pumpWidget(SpeakupaApp(appState: appState));
    await tester.pumpAndSettle();

    expect(find.text('Speakupa'), findsOneWidget);
    expect(find.text('Your Speaking Progress'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Examples'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);
  });

  testWidgets('Search tab finds public speaking topics and examples', (
    tester,
  ) async {
    final appState = await _createTestState();
    await tester.pumpWidget(SpeakupaApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'PREP');
    await tester.pumpAndSettle();

    expect(find.textContaining('PREP'), findsWidgets);
  });

  testWidgets('Practice tab displays checklist and persists checked state', (
    tester,
  ) async {
    final appState = await _createTestState();
    await tester.pumpWidget(SpeakupaApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();

    expect(find.text('Vocal Warm-Up Routine'), findsOneWidget);
    expect(find.text('Speech Outline Builder'), findsOneWidget);
    expect(find.text('Impromptu Speaking Timer'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Speech Readiness Checklist'),
      200,
    );
    expect(find.text('Speech Readiness Checklist'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Define one core message'), 200);
    await tester.ensureVisible(find.text('Define one core message'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Define one core message'));
    await tester.pumpAndSettle();

    expect(appState.checkedChecklistIds.length, 1);
  });

  test('AppState persists studied topics, bookmarks, and theme mode', () async {
    final appState = await _createTestState();

    await appState.toggleTopicStudied('topic-audience-first');
    expect(appState.isTopicStudied('topic-audience-first'), isTrue);

    await appState.toggleTopicBookmark('topic-audience-first');
    expect(appState.bookmarkedTopics.length, 1);

    await appState.toggleExampleBookmark('ex-hook-question');
    expect(appState.bookmarkedExamples.length, 1);

    await appState.setThemeMode(ThemeMode.dark);
    expect(appState.themeMode, ThemeMode.dark);

    await appState.resetAllProgress();
    expect(appState.studiedTopicIds, isEmpty);
    expect(appState.bookmarkedTopicIds, isEmpty);
    expect(appState.bookmarkedExampleIds, isEmpty);
  });
}
