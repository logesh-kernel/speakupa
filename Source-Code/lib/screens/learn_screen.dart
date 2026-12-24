import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../state/app_state.dart';
import '../widgets/progress_summary_card.dart';
import '../widgets/topic_card.dart';
import 'topic_detail_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final state = widget.appState;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final filteredTopics = _selectedCategory == 'All'
        ? state.topics
        : state.topics
            .where((t) => t.category == _selectedCategory)
            .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        ProgressSummaryCard(
          studiedCount: state.studiedTopicIds.length,
          totalTopics: state.topics.length,
          checkedCount: state.checkedChecklistIds.length,
          totalChecklist: state.checklist.length,
          practiceSessions: state.practiceSessions,
        ),
        const SizedBox(height: 16),
        Card(
          color: scheme.secondaryContainer.withValues(alpha: 0.45),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.lightbulb_rounded,
                  color: scheme.secondary,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick Tip',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: scheme.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Pause silently for 2 seconds before your opening sentence. It instantly commands attention and slows your pace.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Browse by Category',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: ['All', ...AppConstants.topicCategories].map((cat) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(cat),
                  selected: _selectedCategory == cat,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _selectedCategory == 'All' ? 'All Study Topics' : _selectedCategory,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '${filteredTopics.length} lessons',
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ...filteredTopics.map(
          (topic) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TopicCard(
              topic: topic,
              isStudied: state.isTopicStudied(topic.id),
              isBookmarked: state.isTopicBookmarked(topic.id),
              onTap: () {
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
      ],
    );
  }
}
