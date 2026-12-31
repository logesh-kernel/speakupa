import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/warmup_data.dart';
import '../theme/app_theme.dart';

class WarmupsPanel extends StatefulWidget {
  const WarmupsPanel({super.key});

  @override
  State<WarmupsPanel> createState() => _WarmupsPanelState();
}

class _WarmupsPanelState extends State<WarmupsPanel> {
  static const List<String> _phases = ['Inhale', 'Hold', 'Exhale', 'Hold'];
  static const int _phaseSeconds = 4;

  Timer? _breathTimer;
  bool _isBreathing = false;
  int _phaseIndex = 0;
  int _secondsInPhase = 0;

  void _toggleBreathing() {
    if (_isBreathing) {
      _breathTimer?.cancel();
      setState(() {
        _isBreathing = false;
        _phaseIndex = 0;
        _secondsInPhase = 0;
      });
      return;
    }

    setState(() {
      _isBreathing = true;
      _phaseIndex = 0;
      _secondsInPhase = 0;
    });
    _breathTimer?.cancel();
    _breathTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _secondsInPhase++;
        if (_secondsInPhase >= _phaseSeconds) {
          _secondsInPhase = 0;
          _phaseIndex = (_phaseIndex + 1) % _phases.length;
        }
      });
    });
  }

  @override
  void dispose() {
    _breathTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final currentPhase = _phases[_phaseIndex];
    final remaining = _phaseSeconds - _secondsInPhase;
    final progress = _isBreathing ? (_secondsInPhase + 1) / _phaseSeconds : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Guided Warmups',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Calm your nerves and loosen your voice in 2 minutes before speaking.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),

        // 4-4-4-4 Box Breathing Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppTheme.accentViolet.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        '4-4-4-4 BOX BREATHING',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.accentViolet,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 156,
                  height: 156,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 156,
                        height: 156,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 10,
                          backgroundColor: colors.surfaceContainerHighest,
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(AppTheme.accentViolet),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _isBreathing ? currentPhase : 'Ready',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.accentViolet,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _isBreathing ? '${remaining}s' : '4s each',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                              fontWeight: FontWeight.w700,
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _toggleBreathing,
                  style: FilledButton.styleFrom(
                    backgroundColor: _isBreathing ? const Color(0xFFD9534F) : AppTheme.accentViolet,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(180, 48),
                  ),
                  icon: Icon(_isBreathing ? Icons.stop_rounded : Icons.air_rounded),
                  label: Text(_isBreathing ? 'Stop Breathing' : 'Start Breathing'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),

        Text(
          'Vocal & Articulation Drills',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        ...kWarmupDrills.map(
          (drill) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppTheme.brandSeed.withValues(alpha: 0.13),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(drill.icon, color: AppTheme.brandSeed, size: 21),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                drill.title,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                '${drill.category}  •  ${drill.seconds}s',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      drill.instruction,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        drill.phrase,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
