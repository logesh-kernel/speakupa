import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:speakupa/screens/practice_screen.dart';
import 'package:speakupa/services/voice_recorder_service.dart';
import 'package:speakupa/theme/app_theme.dart';

class _FakeVoiceRecorderBackend implements VoiceRecorderBackend {
  final StreamController<Duration> _positionCtrl = StreamController<Duration>.broadcast();
  final StreamController<Duration> _durationCtrl = StreamController<Duration>.broadcast();
  final StreamController<void> _completeCtrl = StreamController<void>.broadcast();

  bool permit = true;
  bool started = false;
  bool played = false;
  String? lastPlayedPath;

  @override
  Stream<Duration> get onPositionChanged => _positionCtrl.stream;

  @override
  Stream<Duration> get onDurationChanged => _durationCtrl.stream;

  @override
  Stream<void> get onPlayerComplete => _completeCtrl.stream;

  @override
  Future<bool> hasPermission() async => permit;

  @override
  Future<void> startRecording(String fileName) async {
    started = true;
  }

  @override
  Future<String?> stopRecording() async {
    started = false;
    return 'fake://take-1.m4a';
  }

  @override
  Future<void> play(String path, {required bool isWebUrl}) async {
    played = true;
    lastPlayedPath = path;
  }

  @override
  Future<void> stopPlayback() async {}

  @override
  Future<void> dispose() async {
    await _positionCtrl.close();
    await _durationCtrl.close();
    await _completeCtrl.close();
  }
}

void main() {
  testWidgets('Practice Studio shows 20s and 30s timers, records, saves, and replays', (tester) async {
    final fake = _FakeVoiceRecorderBackend();
    int? recordedSeconds;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: PracticeScreen(
            backend: fake,
            onPracticeRecorded: (s) => recordedSeconds = s,
          ),
        ),
      ),
    );

    // Default 30s timer & preset chips visible
    expect(find.text('00:30'), findsOneWidget);
    expect(find.text('20s'), findsOneWidget);
    expect(find.text('30s'), findsOneWidget);
    expect(find.text('1 min'), findsOneWidget);

    // Switch to 20s timer
    await tester.tap(find.text('20s'));
    await tester.pumpAndSettle();
    expect(find.text('00:20'), findsOneWidget);

    // Tap filler counter +1
    await tester.ensureVisible(find.text('+1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+1'));
    await tester.pumpAndSettle();
    expect(find.text('1 tapped'), findsOneWidget);

    // Start recording
    await tester.ensureVisible(find.text('Record'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record'));
    await tester.pumpAndSettle();
    expect(fake.started, isTrue);
    expect(find.text('RECORDING'), findsOneWidget);
    expect(find.text('Stop & Save'), findsOneWidget);

    // Stop & save recording -> Quick Self-Check sheet appears
    await tester.tap(find.text('Stop & Save'));
    await tester.pumpAndSettle();
    expect(find.text('Quick Self-Check'), findsOneWidget);
    await tester.tap(find.text('4'));
    await tester.enterText(find.byType(TextField).first, 'Slow down on point 2');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(recordedSeconds, isNotNull);
    expect(find.text('Your Recordings (1)'), findsOneWidget);
    expect(find.text('4/5 confidence'), findsOneWidget);
    expect(find.text('Slow down on point 2'), findsOneWidget);
    expect(find.textContaining('Time check:'), findsOneWidget);
    expect(find.byTooltip('Edit self-check'), findsOneWidget);
    expect(find.byTooltip('Play recording'), findsOneWidget);

    // Replay saved recording
    await tester.ensureVisible(find.byTooltip('Play recording'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Play recording'));
    await tester.pumpAndSettle();
    expect(fake.played, isTrue);
    expect(fake.lastPlayedPath, 'fake://take-1.m4a');

    // Delete saved recording
    await tester.tap(find.byTooltip('Delete recording'));
    await tester.pumpAndSettle();
    expect(find.text('Your Recordings (0)'), findsOneWidget);
    expect(find.text('No recordings yet'), findsOneWidget);
  });

  testWidgets('Practice Studio Cue Cards mode steps through deck and adds a card', (tester) async {
    final fake = _FakeVoiceRecorderBackend();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(body: PracticeScreen(backend: fake)),
      ),
    );

    await tester.tap(find.text('Cue Cards'));
    await tester.pumpAndSettle();

    expect(find.text('Presentation Cue Cards'), findsOneWidget);
    expect(find.text('Opening Hook'), findsWidgets);
    expect(find.text('CARD 1 OF 3'), findsOneWidget);

    await tester.ensureVisible(find.text('Next Card'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next Card'));
    await tester.pumpAndSettle();
    expect(find.text('CARD 2 OF 3'), findsOneWidget);
    expect(find.text('Core Point & Example'), findsWidgets);

    await tester.ensureVisible(find.text('Add card'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add card'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Key Demo Point');
    await tester.enterText(find.byType(TextField).at(1), 'Show clear result');
    await tester.tap(find.text('Save Card'));
    await tester.pumpAndSettle();

    expect(find.text('CARD 4 OF 4'), findsOneWidget);
    expect(find.text('Key Demo Point'), findsWidgets);
  });

  testWidgets('Practice Studio Warmups mode runs Box Breathing and lists drills', (tester) async {
    final fake = _FakeVoiceRecorderBackend();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(body: PracticeScreen(backend: fake)),
      ),
    );

    await tester.tap(find.text('Warmups'));
    await tester.pumpAndSettle();

    expect(find.text('Guided Warmups'), findsOneWidget);
    expect(find.text('4-4-4-4 BOX BREATHING'), findsOneWidget);
    expect(find.text('Start Breathing'), findsOneWidget);

    await tester.tap(find.text('Start Breathing'));
    await tester.pumpAndSettle();
    expect(find.text('Inhale'), findsOneWidget);
    expect(find.text('Stop Breathing'), findsOneWidget);

    await tester.tap(find.text('Stop Breathing'));
    await tester.pumpAndSettle();
    expect(find.text('Start Breathing'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Crisp Consonants'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Crisp Consonants'), findsOneWidget);
  });
}
