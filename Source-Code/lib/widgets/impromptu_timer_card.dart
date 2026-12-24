import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../models/practice_prompt.dart';

class ImpromptuTimerCard extends StatefulWidget {
  const ImpromptuTimerCard({
    super.key,
    required this.prompts,
    required this.completedSessions,
    required this.onSessionCompleted,
  });

  final List<PracticePrompt> prompts;
  final int completedSessions;
  final VoidCallback onSessionCompleted;

  @override
  State<ImpromptuTimerCard> createState() => _ImpromptuTimerCardState();
}

class _ImpromptuTimerCardState extends State<ImpromptuTimerCard> {
  final Random _random = Random();
  late int _promptIndex;
  int _selectedSeconds = 60;
  int _remainingSeconds = 60;
  Timer? _timer;
  bool _isRunning = false;
  bool _completedThisRound = false;

  @override
  void initState() {
    super.initState();
    _promptIndex = 0;
    if (widget.prompts.isNotEmpty) {
      _selectedSeconds = widget.prompts[_promptIndex].suggestedSeconds;
      _remainingSeconds = _selectedSeconds;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  PracticePrompt get _currentPrompt => widget.prompts[_promptIndex];

  void _nextPrompt() {
    if (widget.prompts.length <= 1) return;
    _timer?.cancel();
    int next = _promptIndex;
    while (next == _promptIndex) {
      next = _random.nextInt(widget.prompts.length);
    }
    setState(() {
      _promptIndex = next;
      _selectedSeconds = widget.prompts[next].suggestedSeconds;
      _remainingSeconds = _selectedSeconds;
      _isRunning = false;
      _completedThisRound = false;
    });
  }

  void _selectDuration(int seconds) {
    _timer?.cancel();
    setState(() {
      _selectedSeconds = seconds;
      _remainingSeconds = seconds;
      _isRunning = false;
      _completedThisRound = false;
    });
  }

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
      return;
    }

    if (_remainingSeconds == 0) {
      setState(() {
        _remainingSeconds = _selectedSeconds;
        _completedThisRound = false;
      });
    }

    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remainingSeconds = 0;
          _isRunning = false;
          _completedThisRound = true;
        });
        widget.onSessionCompleted();
      } else {
        setState(() => _remainingSeconds -= 1);
      }
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _remainingSeconds = _selectedSeconds;
      _isRunning = false;
      _completedThisRound = false;
    });
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final progress = _selectedSeconds == 0
        ? 0.0
        : (_selectedSeconds - _remainingSeconds) / _selectedSeconds;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.timer_rounded, color: scheme.secondary, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Impromptu Speaking Timer',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  '${widget.completedSessions} done',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _currentPrompt.category.toUpperCase(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.secondary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _currentPrompt.prompt,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tip: ${_currentPrompt.hint}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [30, 45, 60, 90, 120, 360].map((sec) {
                return ChoiceChip(
                  label: Text('${sec}s'),
                  selected: _selectedSeconds == sec,
                  onSelected: (_) => _selectDuration(sec),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Center(
              child: Semantics(
                liveRegion: true,
                label: 'Timer remaining $_remainingSeconds seconds',
                child: Text(
                  _formatTime(_remainingSeconds),
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: _completedThisRound
                        ? Colors.green.shade600
                        : scheme.primary,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 8,
              ),
            ),
            if (_completedThisRound) ...[
              const SizedBox(height: 10),
              Center(
                child: Text(
                  'Great job! Session recorded offline.',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: Colors.green.shade600,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _toggleTimer,
                    icon: Icon(
                      _isRunning
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(
                      _isRunning
                          ? 'Pause'
                          : (_remainingSeconds == 0 ? 'Restart' : 'Start'),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.outlined(
                  onPressed: _resetTimer,
                  tooltip: 'Reset timer',
                  icon: const Icon(Icons.replay_rounded),
                ),
                const SizedBox(width: 4),
                OutlinedButton.icon(
                  onPressed: _nextPrompt,
                  icon: const Icon(Icons.shuffle_rounded, size: 18),
                  label: const Text('Next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
