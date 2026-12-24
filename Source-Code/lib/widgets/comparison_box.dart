import 'package:flutter/material.dart';

class ComparisonBox extends StatelessWidget {
  const ComparisonBox({
    super.key,
    required this.label,
    required this.text,
    required this.isStrong,
    this.trailing,
  });

  final String label;
  final String text;
  final bool isStrong;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final accentColor = isStrong
        ? (isDark ? Colors.green.shade300 : Colors.green.shade800)
        : (isDark ? Colors.orange.shade300 : Colors.deepOrange.shade800);
    final bgColor = isStrong
        ? (isDark
            ? Colors.green.withValues(alpha: 0.14)
            : Colors.green.shade50)
        : (isDark
            ? Colors.deepOrange.withValues(alpha: 0.14)
            : Colors.deepOrange.shade50);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accentColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isStrong
                    ? Icons.check_circle_outline_rounded
                    : Icons.error_outline_rounded,
                size: 18,
                color: accentColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '"$text"',
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.5,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
