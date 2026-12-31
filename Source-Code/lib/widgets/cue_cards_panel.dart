import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/practice_prompts.dart';
import '../models/cue_card.dart';
import '../theme/app_theme.dart';

class CueCardsPanel extends StatefulWidget {
  const CueCardsPanel({
    super.key,
    required this.cards,
    required this.onCardsChanged,
  });

  final List<CueCard> cards;
  final ValueChanged<List<CueCard>> onCardsChanged;

  @override
  State<CueCardsPanel> createState() => _CueCardsPanelState();
}

class _CueCardsPanelState extends State<CueCardsPanel> {
  late List<CueCard> _cards;
  int _activeIndex = 0;
  Timer? _rehearsalTimer;
  bool _isTimerRunning = false;
  int _elapsedSeconds = 0;

  @override
  void initState() {
    super.initState();
    _cards = List<CueCard>.from(widget.cards);
  }

  @override
  void dispose() {
    _rehearsalTimer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    if (_isTimerRunning) {
      _rehearsalTimer?.cancel();
      setState(() => _isTimerRunning = false);
      return;
    }

    setState(() => _isTimerRunning = true);
    _rehearsalTimer?.cancel();
    _rehearsalTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _elapsedSeconds++);
    });
  }

  void _resetTimer() {
    _rehearsalTimer?.cancel();
    setState(() {
      _isTimerRunning = false;
      _elapsedSeconds = 0;
    });
  }

  void _stepCard(int delta) {
    if (_cards.isEmpty) return;
    final next = (_activeIndex + delta).clamp(0, _cards.length - 1);
    setState(() {
      _activeIndex = next;
      _elapsedSeconds = 0;
    });
  }

  Future<void> _openCardEditor({CueCard? existing}) async {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final b1Ctrl = TextEditingController(
      text: (existing != null && existing.bullets.isNotEmpty) ? existing.bullets[0] : '',
    );
    final b2Ctrl = TextEditingController(
      text: (existing != null && existing.bullets.length > 1) ? existing.bullets[1] : '',
    );
    final b3Ctrl = TextEditingController(
      text: (existing != null && existing.bullets.length > 2) ? existing.bullets[2] : '',
    );

    final saved = await showDialog<CueCard>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(existing == null ? 'New Cue Card' : 'Edit Cue Card'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Keep it neat: 1 short title and up to 3 brief talking points.',
                  style: TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Card title',
                    hintText: 'e.g., Main Solution',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: b1Ctrl,
                  decoration: const InputDecoration(
                    labelText: 'Bullet 1',
                    hintText: 'Short talking point',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: b2Ctrl,
                  decoration: const InputDecoration(
                    labelText: 'Bullet 2 (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: b3Ctrl,
                  decoration: const InputDecoration(
                    labelText: 'Bullet 3 (optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final title = titleCtrl.text.trim();
                if (title.isEmpty) return;
                final bullets = [b1Ctrl.text.trim(), b2Ctrl.text.trim(), b3Ctrl.text.trim()]
                    .where((t) => t.isNotEmpty)
                    .toList();
                Navigator.of(dialogContext).pop(
                  CueCard(
                    id: existing?.id ?? 'card_${DateTime.now().microsecondsSinceEpoch}',
                    title: title,
                    bullets: bullets,
                    targetSeconds: existing?.targetSeconds ?? 30,
                  ),
                );
              },
              child: const Text('Save Card'),
            ),
          ],
        );
      },
    );

    if (saved == null || !mounted) return;
    setState(() {
      if (existing == null) {
        _cards.add(saved);
        _activeIndex = _cards.length - 1;
      } else {
        final idx = _cards.indexWhere((c) => c.id == existing.id);
        if (idx != -1) _cards[idx] = saved;
      }
    });
    widget.onCardsChanged(List<CueCard>.from(_cards));
  }

  void _deleteCard(CueCard card) {
    setState(() {
      _cards.removeWhere((c) => c.id == card.id);
      if (_activeIndex >= _cards.length) {
        _activeIndex = _cards.isEmpty ? 0 : _cards.length - 1;
      }
    });
    widget.onCardsChanged(List<CueCard>.from(_cards));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final activeCard = _cards.isEmpty ? null : _cards[_activeIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top header row
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Presentation Cue Cards',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  Text(
                    '1 title + max 3 short bullets per card.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.icon(
              onPressed: () => _openCardEditor(),
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.accentTeal,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 42),
                padding: const EdgeInsets.symmetric(horizontal: 14),
              ),
              icon: const Icon(Icons.add_rounded, size: 20),
              label: const Text('Add card'),
            ),
          ],
        ),
        const SizedBox(height: 16),

        if (activeCard == null)
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.style_outlined, size: 40, color: colors.onSurfaceVariant),
                    const SizedBox(height: 10),
                    Text(
                      'No cue cards yet',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap "Add card" to create clean talking-point cards for your next talk.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
          )
        else ...[
          // Active Rehearsal Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppTheme.accentTeal.withValues(alpha: isDark ? 0.5 : 0.35),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accentTeal.withValues(alpha: isDark ? 0.14 : 0.08),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppTheme.accentTeal.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'CARD ${_activeIndex + 1} OF ${_cards.length}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.accentTeal,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Inline quick rehearsal timer
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        formatDuration(_elapsedSeconds),
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: _isTimerRunning ? 'Pause timer' : 'Start timer',
                      onPressed: _toggleTimer,
                      icon: Icon(
                        _isTimerRunning ? Icons.pause_circle_rounded : Icons.play_circle_rounded,
                        color: AppTheme.accentTeal,
                      ),
                    ),
                    if (_elapsedSeconds > 0)
                      IconButton(
                        tooltip: 'Reset timer',
                        onPressed: _resetTimer,
                        icon: const Icon(Icons.replay_rounded, size: 20),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  activeCard.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 16),
                if (activeCard.bullets.isEmpty)
                  Text(
                    'Add up to 3 short bullets to guide this slide.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                    ),
                  )
                else
                  ...activeCard.bullets.map(
                    (bullet) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 7),
                            width: 9,
                            height: 9,
                            decoration: const BoxDecoration(
                              color: AppTheme.accentTeal,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              bullet,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () => _openCardEditor(existing: activeCard),
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      label: const Text('Edit'),
                    ),
                    const SizedBox(width: 4),
                    TextButton.icon(
                      onPressed: () => _deleteCard(activeCard),
                      style: TextButton.styleFrom(foregroundColor: colors.error),
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      label: const Text('Delete'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Step Previous / Next Controls
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _activeIndex > 0 ? () => _stepCard(-1) : null,
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Previous'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _activeIndex < _cards.length - 1 ? () => _stepCard(1) : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.brandSeed,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('Next Card'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Deck overview strip
          Text(
            'Your Deck (${_cards.length})',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...List.generate(_cards.length, (i) {
            final card = _cards[i];
            final isSelected = i == _activeIndex;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isSelected
                        ? AppTheme.accentTeal
                        : (isDark ? AppTheme.darkBorder : AppTheme.lightBorder),
                    width: isSelected ? 1.8 : 1,
                  ),
                ),
                child: ListTile(
                  onTap: () => setState(() {
                    _activeIndex = i;
                    _elapsedSeconds = 0;
                  }),
                  leading: CircleAvatar(
                    backgroundColor: isSelected
                        ? AppTheme.accentTeal
                        : AppTheme.accentTeal.withValues(alpha: 0.14),
                    foregroundColor: isSelected ? Colors.white : AppTheme.accentTeal,
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  title: Text(
                    card.title,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${card.bullets.length} bullet${card.bullets.length == 1 ? '' : 's'}',
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.visibility_rounded, color: AppTheme.accentTeal, size: 20)
                      : null,
                ),
              ),
            );
          }),
        ],
      ],
    );
  }
}
