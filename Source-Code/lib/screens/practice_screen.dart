import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../core/practice_prompts.dart';
import '../models/cue_card.dart';
import '../models/practice_recording.dart';
import '../services/voice_recorder_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cue_cards_panel.dart';
import '../widgets/self_check_sheet.dart';
import '../widgets/warmups_panel.dart';

enum _PracticeStudioMode { record, cueCards, warmups }

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({
    super.key,
    this.backend,
    this.initialRecordings = const [],
    this.initialCueCards,
    this.onPracticeRecorded,
    this.onRecordingAdded,
    this.onRecordingUpdated,
    this.onRecordingDeleted,
    this.onCueCardsChanged,
  });

  final VoiceRecorderBackend? backend;
  final List<PracticeRecording> initialRecordings;
  final List<CueCard>? initialCueCards;
  final ValueChanged<int>? onPracticeRecorded;
  final ValueChanged<PracticeRecording>? onRecordingAdded;
  final ValueChanged<PracticeRecording>? onRecordingUpdated;
  final ValueChanged<String>? onRecordingDeleted;
  final ValueChanged<List<CueCard>>? onCueCardsChanged;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  late final VoiceRecorderBackend _backend;
  _PracticeStudioMode _mode = _PracticeStudioMode.record;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration>? _durationSub;
  StreamSubscription<void>? _completeSub;
  Timer? _recordingTimer;

  int _selectedPresetSeconds = 30;
  int _elapsedSeconds = 0;
  int _fillerCount = 0;
  int _promptIndex = 1;
  bool _isRecording = false;
  bool _isBusy = false;
  String? _statusMessage;
  String? _errorMessage;

  final List<PracticeRecording> _recordings = [];
  String? _playingId;
  Duration _playPosition = Duration.zero;
  Duration _playDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _backend = widget.backend ?? DeviceVoiceRecorderBackend();
    _recordings.addAll(widget.initialRecordings);

    _positionSub = _backend.onPositionChanged.listen((pos) {
      if (!mounted) return;
      setState(() => _playPosition = pos);
    });
    _durationSub = _backend.onDurationChanged.listen((dur) {
      if (!mounted) return;
      setState(() => _playDuration = dur);
    });
    _completeSub = _backend.onPlayerComplete.listen((_) {
      if (!mounted) return;
      setState(() {
        _playingId = null;
        _playPosition = Duration.zero;
      });
    });
  }

  @override
  void dispose() {
    _recordingTimer?.cancel();
    _positionSub?.cancel();
    _durationSub?.cancel();
    _completeSub?.cancel();
    _backend.dispose();
    super.dispose();
  }

  void _selectPreset(int seconds) {
    if (_isRecording) return;
    setState(() {
      _selectedPresetSeconds = seconds;
      _elapsedSeconds = 0;
      _errorMessage = null;
      _statusMessage = 'Timer set to ${formatPresetLabel(seconds)}. Tap Record when ready.';
    });
  }

  void _nextPrompt() {
    setState(() {
      _promptIndex = (_promptIndex + 1) % kPracticePrompts.length;
    });
  }

  void _applyPromptTimer(PracticePrompt prompt) {
    if (_isRecording) return;
    setState(() {
      _selectedPresetSeconds = prompt.suggestedSeconds;
      _elapsedSeconds = 0;
      _statusMessage = 'Matched timer to ${formatPresetLabel(prompt.suggestedSeconds)} for this prompt.';
    });
  }

  Future<void> _startRecording() async {
    if (_isBusy || _isRecording) return;
    setState(() {
      _isBusy = true;
      _errorMessage = null;
      _statusMessage = null;
    });

    try {
      await _stopPlayback();
      final permitted = await _backend.hasPermission();
      if (!permitted) {
        if (!mounted) return;
        setState(() {
          _isBusy = false;
          _errorMessage = 'Microphone permission was denied. Please allow mic access in your browser or device settings.';
        });
        return;
      }

      final fileName = 'speakupa_${DateTime.now().millisecondsSinceEpoch}';
      await _backend.startRecording(fileName);

      if (!mounted) return;
      setState(() {
        _isRecording = true;
        _isBusy = false;
        _elapsedSeconds = 0;
        _fillerCount = 0;
        _statusMessage = 'Recording live… speak clearly and pause calmly.';
      });

      _recordingTimer?.cancel();
      _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (!mounted || !_isRecording) {
          timer.cancel();
          return;
        }
        setState(() {
          _elapsedSeconds++;
        });
        if (_elapsedSeconds >= _selectedPresetSeconds) {
          _stopRecording(completedAutomatically: true);
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _isRecording = false;
        _errorMessage = 'Could not start recording on this device ($e).';
      });
    }
  }

  Future<void> _stopRecording({bool completedAutomatically = false}) async {
    if (!_isRecording) return;
    _recordingTimer?.cancel();
    final recordedSeconds = _elapsedSeconds;
    final fillers = _fillerCount;
    final targetSeconds = _selectedPresetSeconds;

    setState(() {
      _isBusy = true;
      _isRecording = false;
    });

    try {
      final path = await _backend.stopRecording();
      if (!mounted) return;

      if (path != null && path.isNotEmpty) {
        final takeNumber = _recordings.length + 1;
        final recording = PracticeRecording(
          id: 'rec_${DateTime.now().microsecondsSinceEpoch}',
          title: 'Take $takeNumber  •  ${formatPresetLabel(targetSeconds)} Timer',
          path: path,
          durationSeconds: recordedSeconds == 0 ? 1 : recordedSeconds,
          targetSeconds: targetSeconds,
          fillerCount: fillers,
          createdAt: DateTime.now(),
          isWebUrl: kIsWeb || path.startsWith('blob:') || path.startsWith('http'),
        );
        setState(() {
          _recordings.insert(0, recording);
          _isBusy = false;
          _statusMessage = completedAutomatically
              ? 'Time is up! Saved ${recording.title} below — tap Play to listen back.'
              : 'Saved ${recording.title} below — tap Play to listen back.';
        });
        widget.onPracticeRecorded?.call(recording.durationSeconds);
        widget.onRecordingAdded?.call(recording);

        // Prompt optional post-practice quick self-check.
        final result = await SelfCheckSheet.show(
          context,
          takeTitle: recording.title,
        );
        if (!mounted || result == null) return;
        if (result.confidenceRating != null || result.note != null) {
          final updated = recording.copyWith(
            confidenceRating: result.confidenceRating,
            note: result.note,
          );
          setState(() {
            final idx = _recordings.indexWhere((r) => r.id == recording.id);
            if (idx != -1) _recordings[idx] = updated;
          });
          widget.onRecordingUpdated?.call(updated);
        }
      } else {
        setState(() {
          _isBusy = false;
          _errorMessage = 'No audio was captured. Try recording for at least a second.';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorMessage = 'Could not save recording ($e).';
      });
    }
  }

  Future<void> _togglePlayback(PracticeRecording recording) async {
    if (_isRecording) return;
    if (_playingId == recording.id) {
      await _stopPlayback();
      return;
    }

    setState(() {
      _errorMessage = null;
      _playingId = recording.id;
      _playPosition = Duration.zero;
      _playDuration = Duration(seconds: recording.durationSeconds);
    });

    try {
      await _backend.play(recording.path, isWebUrl: recording.isWebUrl);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _playingId = null;
        _errorMessage = 'Could not replay audio ($e).';
      });
    }
  }

  Future<void> _stopPlayback() async {
    if (_playingId == null) return;
    try {
      await _backend.stopPlayback();
    } catch (_) {
      // Ignore stop errors during cleanup.
    }
    if (!mounted) return;
    setState(() {
      _playingId = null;
      _playPosition = Duration.zero;
    });
  }

  void _deleteRecording(PracticeRecording recording) {
    if (_playingId == recording.id) {
      _stopPlayback();
    }
    setState(() {
      _recordings.removeWhere((item) => item.id == recording.id);
    });
    widget.onRecordingDeleted?.call(recording.id);
  }

  Future<void> _editSelfCheck(PracticeRecording recording) async {
    final result = await SelfCheckSheet.show(
      context,
      takeTitle: recording.title,
      initialRating: recording.confidenceRating,
      initialNote: recording.note,
    );
    if (!mounted || result == null) return;
    final updated = recording.copyWith(
      confidenceRating: result.confidenceRating,
      note: result.note,
    );
    setState(() {
      final idx = _recordings.indexWhere((r) => r.id == recording.id);
      if (idx != -1) _recordings[idx] = updated;
    });
    widget.onRecordingUpdated?.call(updated);
  }

  ({String label, Color color}) _timeCheckStatus(PracticeRecording rec) {
    if (rec.targetSeconds <= 0) {
      return (label: 'Completed', color: AppTheme.accentTeal);
    }
    final ratio = rec.durationSeconds / rec.targetSeconds;
    if (ratio >= 0.8 && ratio <= 1.05) {
      return (label: 'On target', color: AppTheme.accentTeal);
    } else if (ratio < 0.8) {
      return (label: 'Short', color: AppTheme.accentAmber);
    }
    return (label: 'Over time', color: const Color(0xFFD9534F));
  }

  void _resetSession() {
    if (_isRecording) return;
    setState(() {
      _elapsedSeconds = 0;
      _fillerCount = 0;
      _errorMessage = null;
      _statusMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final prompt = kPracticePrompts[_promptIndex];

    final remainingSeconds = (_selectedPresetSeconds - _elapsedSeconds).clamp(0, _selectedPresetSeconds);
    final progress = _selectedPresetSeconds == 0 ? 0.0 : (_elapsedSeconds / _selectedPresetSeconds).clamp(0.0, 1.0);

    final Color ringColor;
    if (_isRecording && remainingSeconds <= (_selectedPresetSeconds * 0.25).ceil()) {
      ringColor = AppTheme.accentAmber;
    } else if (_isRecording) {
      ringColor = const Color(0xFFD9534F);
    } else if (_elapsedSeconds > 0 && remainingSeconds == 0) {
      ringColor = AppTheme.accentTeal;
    } else {
      ringColor = AppTheme.brandSeed;
    }

    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            children: [
              // Header
              Text(
                'Practice Studio',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Record takes, rehearse cue cards, and warm up before you speak.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),

              // 3-Mode Studio Switcher
              SegmentedButton<_PracticeStudioMode>(
                segments: const [
                  ButtonSegment(
                    value: _PracticeStudioMode.record,
                    icon: Icon(Icons.mic_rounded),
                    label: Text('Record'),
                  ),
                  ButtonSegment(
                    value: _PracticeStudioMode.cueCards,
                    icon: Icon(Icons.style_outlined),
                    label: Text('Cue Cards'),
                  ),
                  ButtonSegment(
                    value: _PracticeStudioMode.warmups,
                    icon: Icon(Icons.air_rounded),
                    label: Text('Warmups'),
                  ),
                ],
                selected: {_mode},
                onSelectionChanged: _isRecording
                    ? null
                    : (selection) => setState(() => _mode = selection.first),
              ),
              const SizedBox(height: 20),

              if (_mode == _PracticeStudioMode.cueCards)
                CueCardsPanel(
                  cards: widget.initialCueCards ?? kStarterCueCards,
                  onCardsChanged: widget.onCueCardsChanged ?? (_) {},
                )
              else if (_mode == _PracticeStudioMode.warmups)
                const WarmupsPanel()
              else ...[
              // Prompt Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.accentViolet.withValues(alpha: isDark ? 0.16 : 0.08),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.accentViolet.withValues(alpha: 0.28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.accentViolet.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            prompt.category.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.accentViolet,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: _nextPrompt,
                          style: TextButton.styleFrom(
                            minimumSize: const Size(0, 38),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                          ),
                          icon: const Icon(Icons.shuffle_rounded, size: 17),
                          label: const Text('New prompt'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      prompt.text,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: _isRecording ? null : () => _applyPromptTimer(prompt),
                      style: TextButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      icon: const Icon(Icons.timer_outlined, size: 16),
                      label: Text('Use ${formatPresetLabel(prompt.suggestedSeconds)} timer'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Timer Presets
              Text(
                'Choose Timer',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: kTimerPresetSeconds.map((seconds) {
                  final isSelected = _selectedPresetSeconds == seconds;
                  return ChoiceChip(
                    label: Text(
                      formatPresetLabel(seconds),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : colors.onSurface,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: AppTheme.brandSeed,
                    checkmarkColor: Colors.white,
                    onSelected: _isRecording ? null : (_) => _selectPreset(seconds),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),

              // Hero Timer & Recorder Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [
                      // Countdown Ring
                      SizedBox(
                        width: 196,
                        height: 196,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 196,
                              height: 196,
                              child: CircularProgressIndicator(
                                value: _isRecording || _elapsedSeconds > 0 ? progress : 0,
                                strokeWidth: 12,
                                backgroundColor: colors.surfaceContainerHighest,
                                valueColor: AlwaysStoppedAnimation<Color>(ringColor),
                                strokeCap: StrokeCap.round,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  formatDuration(remainingSeconds),
                                  style: theme.textTheme.displaySmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: colors.onSurface,
                                    fontFeatures: const [FontFeature.tabularFigures()],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: ringColor.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    _isRecording
                                        ? 'RECORDING'
                                        : (_elapsedSeconds > 0 && remainingSeconds == 0
                                            ? 'DONE'
                                            : 'READY'),
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      color: ringColor,
                                      letterSpacing: 0.8,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Status or Error feedback
                      if (_errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.redAccent.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.redAccent.withValues(alpha: 0.35)),
                            ),
                            child: Text(
                              _errorMessage!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isDark ? Colors.red.shade200 : Colors.red.shade800,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                      else if (_statusMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Text(
                            _statusMessage!,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),

                      // Main Record / Stop & Reset Controls
                      Wrap(
                        spacing: 12,
                        runSpacing: 10,
                        alignment: WrapAlignment.center,
                        children: [
                          FilledButton.icon(
                            onPressed: _isBusy
                                ? null
                                : (_isRecording ? _stopRecording : _startRecording),
                            style: FilledButton.styleFrom(
                              backgroundColor:
                                  _isRecording ? const Color(0xFFD9534F) : AppTheme.brandSeed,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(180, 52),
                            ),
                            icon: Icon(
                              _isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                              size: 24,
                            ),
                            label: Text(
                              _isRecording ? 'Stop & Save' : 'Record',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: _isRecording ? null : _resetSession,
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(110, 52),
                            ),
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Reset'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Tactile Filler-Word Counter
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppTheme.accentAmber.withValues(alpha: isDark ? 0.12 : 0.08),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppTheme.accentAmber.withValues(alpha: 0.28),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.touch_app_rounded,
                              color: AppTheme.accentAmber,
                              size: 22,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Filler Words ("um", "uh", "like")',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '$_fillerCount tapped',
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: AppTheme.accentAmber,
                                      fontFeatures: const [FontFeature.tabularFigures()],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Remove 1 filler',
                              onPressed: _fillerCount > 0
                                  ? () => setState(() => _fillerCount--)
                                  : null,
                              icon: const Icon(Icons.remove_circle_outline_rounded),
                            ),
                            FilledButton(
                              onPressed: () => setState(() => _fillerCount++),
                              style: FilledButton.styleFrom(
                                backgroundColor: AppTheme.accentAmber,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(56, 44),
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                              ),
                              child: const Text('+1'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),

              // Recorded Takes (Replay Section)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Your Recordings (${_recordings.length})',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              if (_recordings.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                    child: Column(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.graphic_eq_rounded, color: colors.primary, size: 28),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No recordings yet',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Choose a 20s or 30s timer above and tap Record to capture your first take and replay it anytime.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ..._recordings.map((rec) {
                  final isPlaying = _playingId == rec.id;
                  final totalMs = isPlaying && _playDuration.inMilliseconds > 0
                      ? _playDuration.inMilliseconds
                      : rec.durationSeconds * 1000;
                  final currentMs = isPlaying ? _playPosition.inMilliseconds.clamp(0, totalMs) : 0;
                  final playProgress = totalMs > 0 ? currentMs / totalMs : 0.0;
                  final timeCheck = _timeCheckStatus(rec);
                  final targetRatio = rec.targetSeconds > 0
                      ? (rec.durationSeconds / rec.targetSeconds).clamp(0.0, 1.0)
                      : 1.0;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                IconButton.filled(
                                  tooltip: isPlaying ? 'Stop playback' : 'Play recording',
                                  onPressed: _isRecording ? null : () => _togglePlayback(rec),
                                  style: IconButton.styleFrom(
                                    backgroundColor:
                                        isPlaying ? AppTheme.accentTeal : AppTheme.brandSeed,
                                    foregroundColor: Colors.white,
                                    minimumSize: const Size(48, 48),
                                  ),
                                  icon: Icon(
                                    isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
                                    size: 26,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        rec.title,
                                        style: theme.textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Wrap(
                                        spacing: 10,
                                        runSpacing: 4,
                                        children: [
                                          Text(
                                            formatDuration(rec.durationSeconds),
                                            style: theme.textTheme.bodySmall?.copyWith(
                                              color: colors.onSurfaceVariant,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Text(
                                            '${rec.fillerCount} filler${rec.fillerCount == 1 ? '' : 's'}',
                                            style: theme.textTheme.bodySmall?.copyWith(
                                              color: AppTheme.accentAmber,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          if (rec.confidenceRating != null)
                                            Text(
                                              '${rec.confidenceRating}/5 confidence',
                                              style: theme.textTheme.bodySmall?.copyWith(
                                                color: AppTheme.brandSeed,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                        ],
                                      ),
                                      if (rec.note != null && rec.note!.isNotEmpty) ...[
                                        const SizedBox(height: 4),
                                        Text(
                                          rec.note!,
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            color: colors.onSurfaceVariant,
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Edit self-check',
                                  onPressed: () => _editSelfCheck(rec),
                                  icon: Icon(
                                    Icons.rate_review_outlined,
                                    color: colors.primary,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Delete recording',
                                  onPressed: () => _deleteRecording(rec),
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            // Sleek Self Time-Check Strip
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: timeCheck.color.withValues(alpha: isDark ? 0.14 : 0.08),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.schedule_rounded, size: 15, color: timeCheck.color),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Time check: ${formatDuration(rec.durationSeconds)} / ${formatDuration(rec.targetSeconds)}',
                                        style: theme.textTheme.labelMedium?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontFeatures: const [FontFeature.tabularFigures()],
                                        ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: timeCheck.color.withValues(alpha: 0.16),
                                          borderRadius: BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          timeCheck.label,
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            color: timeCheck.color,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      value: targetRatio,
                                      minHeight: 5,
                                      backgroundColor: timeCheck.color.withValues(alpha: 0.18),
                                      valueColor: AlwaysStoppedAnimation<Color>(timeCheck.color),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isPlaying) ...[
                              const SizedBox(height: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: playProgress,
                                  minHeight: 6,
                                  backgroundColor: colors.surfaceContainerHighest,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(AppTheme.accentTeal),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${formatDuration(_playPosition.inSeconds)} / ${formatDuration(totalMs ~/ 1000)}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: AppTheme.accentTeal,
                                  fontWeight: FontWeight.w700,
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
