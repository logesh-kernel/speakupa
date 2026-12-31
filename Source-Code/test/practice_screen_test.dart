import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/screens/practice_screen.dart';
import 'package:rainwater_calculator/services/voice_recorder_service.dart';
import 'package:rainwater_calculator/theme/app_theme.dart';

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

    // Stop & save recording
    await tester.tap(find.text('Stop & Save'));
    await tester.pumpAndSettle();
    expect(recordedSeconds, isNotNull);
    expect(find.text('Your Recordings (1)'), findsOneWidget);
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
}
