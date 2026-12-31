import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

abstract class VoiceRecorderBackend {
  Stream<Duration> get onPositionChanged;
  Stream<Duration> get onDurationChanged;
  Stream<void> get onPlayerComplete;

  Future<bool> hasPermission();
  Future<void> startRecording(String fileName);
  Future<String?> stopRecording();
  Future<void> play(String path, {required bool isWebUrl});
  Future<void> stopPlayback();
  Future<void> dispose();
}

class DeviceVoiceRecorderBackend implements VoiceRecorderBackend {
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();

  @override
  Stream<Duration> get onPositionChanged => _player.onPositionChanged;

  @override
  Stream<Duration> get onDurationChanged => _player.onDurationChanged;

  @override
  Stream<void> get onPlayerComplete => _player.onPlayerComplete;

  @override
  Future<bool> hasPermission() async {
    return _recorder.hasPermission();
  }

  @override
  Future<void> startRecording(String fileName) async {
    String path = '';
    if (!kIsWeb) {
      final dir = await getApplicationDocumentsDirectory();
      path = '${dir.path}/$fileName.m4a';
    }
    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: path,
    );
  }

  @override
  Future<String?> stopRecording() async {
    return _recorder.stop();
  }

  @override
  Future<void> play(String path, {required bool isWebUrl}) async {
    await _player.stop();
    if (isWebUrl || kIsWeb) {
      await _player.play(UrlSource(path));
    } else {
      await _player.play(DeviceFileSource(path));
    }
  }

  @override
  Future<void> stopPlayback() async {
    await _player.stop();
  }

  @override
  Future<void> dispose() async {
    await _player.dispose();
    await _recorder.dispose();
  }
}
