import 'package:flutter/material.dart';

import '../models/checklist_item.dart';
import '../models/speech_example.dart';
import '../models/topic.dart';
import '../state/app_state.dart';
import '../widgets/empty_state.dart';
import '../widgets/example_card.dart';
import '../widgets/topic_card.dart';
import 'example_detail_screen.dart';
import 'topic_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  String _scope = 'All'; // All, Topics, Examples, Checklist

  static const List<String> _suggestions = [
    'pause',
    'hook',
    'anxiety',
    'eye contact',
    'PREP',
    'Q&A',
    'story',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyQuery(String value, {bool saveRecent = false}) {
    _controller.text = value;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: value.length),
    );
    setState(() => _query = value);
    if (saveRecent && value.trim().isNotEmpty) {
      widget.appState.addRecentSearch(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.appState;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final q = _query.trim().toLowerCase();

    final allMatchingTopics = <Topic>[];
    final allMatchingExamples = <SpeechExample>[];
    final allMatchingChecklist = <ChecklistItem>[];

    if (q.isNotEmpty) {
      allMatchingTopics.addAll(
        state.topics.where((t) {
          return t.title.toLowerCase().contains(q) ||
              t.category.toLowerCase().contains(q) ||
              t.summary.toLowerCase().contains(q) ||
              t.keyTakeaways.any((k) => k.toLowerCase().contains(q)) ||
              t.sections.any(
                (s) =>
                    s.heading.toLowerCase().contains(q) ||
                    s.body.toLowerCase().contains(q),
              );
        }),
      );
      allMatchingExamples.addAll(
        state.examples.where((e) {
          return e.title.toLowerCase().contains(q) ||
              e.category.toLowerCase().contains(q) ||
              e.context.toLowerCase().contains(q) ||
              e.beforeText.toLowerCase().contains(q) ||
              e.afterText.toLowerCase().contains(q) ||
              e.whyItWorks.toLowerCase().contains(q) ||
              e.tags.any((tag) => tag.toLowerCase().contains(q));
        }),
      );
      allMatchingChecklist.addAll(
        state.checklist.where((c) {
          return c.title.toLowerCase().contains(q) ||
              c.phase.toLowerCase().contains(q) ||
              c.description.toLowerCase().contains(q);
        }),
      );
    }

    final matchingTopics =
        (_scope == 'All' || _scope == 'Topics') ? allMatchingTopics : <Topic>[];
    final matchingExamples = (_scope == 'All' || _scope == 'Examples')
        ? allMatchingExamples
        : <SpeechExample>[];
    final matchingChecklist = (_scope == 'All' || _scope == 'Checklist')
        ? allMatchingChecklist
        : <ChecklistItem>[];

    final allCount = allMatchingTopics.length +
        allMatchingExamples.length +
        allMatchingChecklist.length;
    final totalResults = matchingTopics.length +
        matchingExamples.length +
        matchingChecklist.length;

    final scopeCounts = <String, int>{
      'All': allCount,
      'Topics': allMatchingTopics.length,
      'Examples': allMatchingExamples.length,
      'Checklist': allMatchingChecklist.length,
    };

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        TextField(
          controller: _controller,
          textInputAction: TextInputAction.search,
          onChanged: (val) => setState(() => _query = val),
          onSubmitted: (val) => _applyQuery(val, saveRecent: true),
          decoration: InputDecoration(
            hintText: 'Search topics, examples, or checklist tips...',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _query.isNotEmpty
                ? IconButton(
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => _applyQuery(''),
                  )
                : null,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 38,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: ['All', 'Topics', 'Examples', 'Checklist'].map((scope) {
              final count = scopeCounts[scope] ?? 0;
              final label = q.isEmpty ? scope : '$scope ($count)';
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(label),
                  selected: _scope == scope,
                  onSelected: (_) => setState(() => _scope = scope),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
        if (q.isEmpty) ...[
          if (state.recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Searches',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: state.clearRecentSearches,
                  child: const Text('Clear'),
                ),
              ],
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: state.recentSearches
                  .map(
                    (term) => ActionChip(
                      avatar: const Icon(Icons.history_rounded, size: 16),
                      label: Text(term),
                      onPressed: () => _applyQuery(term),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
          ],
          Text(
            'Popular Keywords',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _suggestions
                .map(
                  (term) => ActionChip(
                    label: Text(term),
                    onPressed: () => _applyQuery(term, saveRecent: true),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 32),
          const EmptyState(
            icon: Icons.manage_search_rounded,
            title: 'Search everything offline',
            subtitle:
                'Find study lessons, before/after examples, and pre-speech checklist tips in seconds.',
          ),
        ] else if (totalResults == 0) ...[
          EmptyState(
            icon: Icons.search_off_rounded,
            title: 'No results for "$_query"',
            subtitle: 'Try a shorter keyword like "hook", "pause", or "story".',
          ),
        ] else ...[
          Text(
            '$totalResults ${totalResults == 1 ? 'result' : 'results'} found',
            style: theme.textTheme.labelLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          if (matchingTopics.isNotEmpty) ...[
            Text(
              'Topics (${matchingTopics.length})',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            ...matchingTopics.map(
              (topic) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TopicCard(
                  topic: topic,
                  isStudied: state.isTopicStudied(topic.id),
                  isBookmarked: state.isTopicBookmarked(topic.id),
                  onTap: () {
                    state.addRecentSearch(_query);
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => TopicDetailScreen(
                          appState: state,
                          topic: topic,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (matchingExamples.isNotEmpty) ...[
            Text(
              'Examples (${matchingExamples.length})',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            ...matchingExamples.map(
              (example) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ExampleCard(
                  example: example,
                  isBookmarked: state.isExampleBookmarked(example.id),
                  onToggleBookmark: () =>
                      state.toggleExampleBookmark(example.id),
                  onTap: () {
                    state.addRecentSearch(_query);
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ExampleDetailScreen(
                          appState: state,
                          example: example,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (matchingChecklist.isNotEmpty) ...[
            Text(
              'Checklist Tips (${matchingChecklist.length})',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            ...matchingChecklist.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: CheckboxListTile(
                    value: state.isChecklistChecked(item.id),
                    onChanged: (_) => state.toggleChecklistItem(item.id),
                    title: Text(
                      item.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('${item.phase} • ${item.description}'),
                  ),
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}
