import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class SelfCheckResult {
  const SelfCheckResult({
    this.confidenceRating,
    this.note,
  });

  final int? confidenceRating;
  final String? note;
}

class SelfCheckSheet extends StatefulWidget {
  const SelfCheckSheet({
    super.key,
    required this.takeTitle,
    this.initialRating,
    this.initialNote,
  });

  final String takeTitle;
  final int? initialRating;
  final String? initialNote;

  static Future<SelfCheckResult?> show(
    BuildContext context, {
    required String takeTitle,
    int? initialRating,
    String? initialNote,
  }) {
    return showModalBottomSheet<SelfCheckResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => SelfCheckSheet(
        takeTitle: takeTitle,
        initialRating: initialRating,
        initialNote: initialNote,
      ),
    );
  }

  @override
  State<SelfCheckSheet> createState() => _SelfCheckSheetState();
}

class _SelfCheckSheetState extends State<SelfCheckSheet> {
  static const List<String> _labels = [
    'Shaky',
    'Warming up',
    'Steady',
    'Strong',
    'Confident',
  ];

  int? _rating;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _rating = widget.initialRating;
    _noteController = TextEditingController(text: widget.initialNote ?? '');
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    final trimmed = _noteController.text.trim();
    Navigator.of(context).pop(
      SelfCheckResult(
        confidenceRating: _rating,
        note: trimmed.isEmpty ? null : trimmed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Self-Check',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Optional reflection for ${widget.takeTitle}.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'How confident did you feel? (1–5)',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(5, (index) {
              final value = index + 1;
              final isSelected = _rating == value;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: index == 4 ? 0 : 8),
                  child: Material(
                    color: isSelected
                        ? AppTheme.brandSeed
                        : colors.surfaceContainerHighest.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      onTap: () => setState(() {
                        _rating = isSelected ? null : value;
                      }),
                      borderRadius: BorderRadius.circular(14),
                      child: SizedBox(
                        height: 52,
                        child: Center(
                          child: Text(
                            '$value',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: isSelected ? Colors.white : colors.onSurface,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          if (_rating != null) ...[
            const SizedBox(height: 8),
            Text(
              '$_rating / 5  •  ${_labels[_rating! - 1]}',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.brandSeed,
              ),
            ),
          ],
          const SizedBox(height: 18),
          TextField(
            controller: _noteController,
            maxLength: 80,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
            decoration: InputDecoration(
              labelText: '1-line note (optional)',
              hintText: 'e.g., Slow down on point 2',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(null),
                  child: const Text('Skip'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _save,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.accentTeal,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Save'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
