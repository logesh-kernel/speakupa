import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/constants/app_constants.dart';
import '../state/app_state.dart';
import 'example_detail_screen.dart';
import 'topic_detail_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final savedTopics = appState.bookmarkedTopics;
        final savedExamples = appState.bookmarkedExamples;

        return Scaffold(
          appBar: AppBar(title: const Text('Saved & Settings')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              Text(
                'Appearance',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        icon: Icon(Icons.brightness_auto_rounded),
                        label: Text('System'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_rounded),
                        label: Text('Light'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_rounded),
                        label: Text('Dark'),
                      ),
                    ],
                    selected: {appState.themeMode},
                    onSelectionChanged: (selection) {
                      appState.setThemeMode(selection.first);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'Saved Topics (${savedTopics.length})',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              if (savedTopics.isEmpty)
                Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.bookmark_border_rounded,
                      color: scheme.onSurfaceVariant,
                    ),
                    title: const Text('No bookmarked topics yet'),
                    subtitle: const Text(
                      'Tap the bookmark icon on any lesson to save it here.',
                    ),
                  ),
                )
              else
                Card(
                  child: Column(
                    children: savedTopics
                        .map(
                          (topic) => ListTile(
                            leading: Icon(
                              AppConstants.iconForCategory(topic.category),
                              color: scheme.primary,
                            ),
                            title: Text(topic.title),
                            subtitle: Text(topic.category),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => TopicDetailScreen(
                                    appState: appState,
                                    topic: topic,
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                        .toList(),
                  ),
                ),
              const SizedBox(height: 20),
              Text(
                'Saved Examples (${savedExamples.length})',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              if (savedExamples.isEmpty)
                Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.bookmark_border_rounded,
                      color: scheme.onSurfaceVariant,
                    ),
                    title: const Text('No bookmarked examples yet'),
                    subtitle: const Text(
                      'Save strong phrasing comparisons for quick review.',
                    ),
                  ),
                )
              else
                Card(
                  child: Column(
                    children: savedExamples
                        .map(
                          (example) => ListTile(
                            leading: Icon(
                              AppConstants.iconForCategory(example.category),
                              color: scheme.secondary,
                            ),
                            title: Text(example.title),
                            subtitle: Text(example.category),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => ExampleDetailScreen(
                                    appState: appState,
                                    example: example,
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                        .toList(),
                  ),
                ),
              const SizedBox(height: 24),
              Text(
                'Data & Progress',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                child: ListTile(
                  leading: Icon(
                    Icons.ios_share_rounded,
                    color: scheme.primary,
                  ),
                  title: const Text(
                    'Copy Progress Summary',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Copy a plain-text report of your lessons, checklist, and sessions.',
                  ),
                  onTap: () async {
                    final studied = appState.studiedTopicIds.length;
                    final totalTopics = appState.topics.length;
                    final checked = appState.checkedChecklistIds.length;
                    final totalChecklist = appState.checklist.length;
                    final summary = [
                      'Speakupa Progress Summary',
                      '-------------------------',
                      'Topics studied: $studied/$totalTopics',
                      'Checklist completed: $checked/$totalChecklist',
                      'Impromptu sessions: ${appState.practiceSessions}',
                      'Bookmarked topics: ${savedTopics.length}',
                      'Bookmarked examples: ${savedExamples.length}',
                      'Speech outline saved: ${appState.speechOutline.isEmpty ? 'No' : 'Yes'}',
                    ].join('\n');
                    await Clipboard.setData(ClipboardData(text: summary));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Progress summary copied to clipboard'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: ListTile(
                  leading: Icon(
                    Icons.delete_outline_rounded,
                    color: scheme.error,
                  ),
                  title: Text(
                    'Reset All Progress',
                    style: TextStyle(
                      color: scheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: const Text(
                    'Clears studied lessons, bookmarks, checklist, and sessions.',
                  ),
                  onTap: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Reset all progress?'),
                        content: const Text(
                          'This clears your studied topics, saved bookmarks, checklist marks, recent searches, and practice session count.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: const Text('Cancel'),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                    );
                    if (confirmed == true) {
                      await appState.resetAllProgress();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Progress reset')),
                        );
                      }
                    }
                  },
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  '${AppConstants.appName} • Offline-first public speaking coach',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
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
