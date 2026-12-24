import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/speech_example.dart';
import '../state/app_state.dart';
import '../widgets/comparison_box.dart';

class ExampleDetailScreen extends StatelessWidget {
  const ExampleDetailScreen({
    super.key,
    required this.appState,
    required this.example,
  });

  final AppState appState;
  final SpeechExample example;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final isBookmarked = appState.isExampleBookmarked(example.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(example.category),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark example',
                icon: Icon(
                  isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isBookmarked ? scheme.secondary : null,
                ),
                onPressed: () => appState.toggleExampleBookmark(example.id),
              ),
              const SizedBox(width: 4),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text(example.difficulty)),
                  ...example.tags.map(
                    (tag) => Chip(label: Text('#$tag')),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                example.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Context: ${example.context}',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 20),
              ComparisonBox(
                label: 'Before (Common / Flat)',
                text: example.beforeText,
                isStrong: false,
              ),
              const SizedBox(height: 14),
              ComparisonBox(
                label: 'After (Clear / Engaging)',
                text: example.afterText,
                isStrong: true,
                trailing: IconButton(
                  tooltip: 'Copy stronger phrasing',
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.copy_rounded, size: 18),
                  onPressed: () async {
                    await Clipboard.setData(
                      ClipboardData(text: example.afterText),
                    );
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Copied stronger example to clipboard'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.psychology_rounded,
                            color: scheme.primary,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Why It Works',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: scheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        example.whyItWorks,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
