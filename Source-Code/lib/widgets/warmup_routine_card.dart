import 'package:flutter/material.dart';

import '../models/warmup_exercise.dart';

class WarmupRoutineCard extends StatefulWidget {
  const WarmupRoutineCard({
    super.key,
    required this.warmups,
  });

  final List<WarmupExercise> warmups;

  @override
  State<WarmupRoutineCard> createState() => _WarmupRoutineCardState();
}

class _WarmupRoutineCardState extends State<WarmupRoutineCard> {
  final Set<String> _completedIds = {};
  bool _expanded = false;

  int get _totalSeconds =>
      widget.warmups.fold(0, (sum, w) => sum + w.durationSeconds);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final done = _completedIds.length;
    final total = widget.warmups.length;
    final minutes = (_totalSeconds / 60).ceil();

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Semantics(
            button: true,
            expanded: _expanded,
            label:
                'Vocal Warm-Up Routine, $done of $total completed, tap to ${_expanded ? 'collapse' : 'expand'}',
            child: InkWell(
              onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: scheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.graphic_eq_rounded,
                      color: scheme.onSecondaryContainer,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Vocal Warm-Up Routine',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '$done/$total done • ~$minutes min pre-speech prep',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: scheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
          ),
          if (_expanded) ...[
            const Divider(height: 1),
            ...widget.warmups.map((exercise) {
              final isDone = _completedIds.contains(exercise.id);
              return CheckboxListTile(
                value: isDone,
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (_) {
                  setState(() {
                    if (isDone) {
                      _completedIds.remove(exercise.id);
                    } else {
                      _completedIds.add(exercise.id);
                    }
                  });
                },
                title: Row(
                  children: [
                    Expanded(
                      child: Text(
                        exercise.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration:
                              isDone ? TextDecoration.lineThrough : null,
                          color: isDone ? scheme.onSurfaceVariant : null,
                        ),
                      ),
                    ),
                    Text(
                      '${exercise.durationSeconds}s',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('${exercise.focus} • ${exercise.instruction}'),
                ),
              );
            }),
            if (done > 0)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => setState(_completedIds.clear),
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Reset warm-up'),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
