import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speakupa/app.dart';
import 'package:speakupa/models/speech_outline.dart';
import 'package:speakupa/screens/topic_detail_screen.dart';
import 'package:speakupa/services/storage_service.dart';
import 'package:speakupa/state/app_state.dart';

Future<AppState> _createTestState() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  return AppState(StorageService(prefs));
}

void main() {
  test('SpeechOutline formats non-empty fields and persists via AppState',
      () async {
    const empty = SpeechOutline();
    expect(empty.isEmpty, isTrue);

    const outline = SpeechOutline(
      title: 'Speak Clearly',
      hook: 'Start with a silent 2-second pause.',
      point1: 'Know your core message',
      point2: 'Use concrete examples',
      close: 'Practice once out loud tonight.',
    );

    expect(outline.isEmpty, isFalse);
    final formatted = outline.toFormattedText();
    expect(formatted, contains('Talk Title: Speak Clearly'));
    expect(formatted, contains('1. Know your core message'));
    expect(formatted, contains('2. Use concrete examples'));
    expect(formatted, contains('Closing Call-to-Action:'));

    final appState = await _createTestState();
    await appState.saveSpeechOutline(outline);
    expect(appState.speechOutline.title, 'Speak Clearly');

    await appState.clearSpeechOutline();
    expect(appState.speechOutline.isEmpty, isTrue);
  });

  test('Examples library contains 17 curated examples including body language',
      () async {
    final appState = await _createTestState();
    expect(appState.examples.length, 17);
    expect(
      appState.examples.any((e) => e.id == 'ex-body-opener'),
      isTrue,
    );
    expect(
      appState.examples.any((e) => e.id == 'ex-pace-keyline'),
      isTrue,
    );
  });

  testWidgets('TopicDetailScreen shows lesson progress and Next Lesson link',
      (tester) async {
    final appState = await _createTestState();
    final firstTopic = appState.topics.first;
    final secondTopic = appState.topics[1];

    await tester.pumpWidget(
      MaterialApp(
        home: TopicDetailScreen(appState: appState, topic: firstTopic),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Lesson 1 of ${appState.topics.length}'),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(find.text('Next Lesson'), 300);
    await tester.ensureVisible(find.text('Next Lesson'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next Lesson'));
    await tester.pumpAndSettle();

    expect(
      find.text('Lesson 2 of ${appState.topics.length}'),
      findsOneWidget,
    );
    expect(find.text(secondTopic.title), findsOneWidget);
  });

  testWidgets('WarmupRoutineCard expands and tracks completed steps',
      (tester) async {
    final appState = await _createTestState();
    await tester.pumpWidget(SpeakupaApp(appState: appState));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();

    expect(find.textContaining('0/6 done'), findsOneWidget);

    await tester.tap(find.text('Vocal Warm-Up Routine'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Box Breathing Reset'));
    await tester.pumpAndSettle();

    expect(find.textContaining('1/6 done'), findsOneWidget);
  });
}
