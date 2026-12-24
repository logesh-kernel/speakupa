import 'dart:math';

import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../state/app_state.dart';
import '../widgets/empty_state.dart';
import '../widgets/example_card.dart';
import 'example_detail_screen.dart';

class ExamplesScreen extends StatefulWidget {
  const ExamplesScreen({super.key, required this.appState});

  final AppState appState;

  @override
  State<ExamplesScreen> createState() => _ExamplesScreenState();
}

class _ExamplesScreenState extends State<ExamplesScreen> {
  final Random _random = Random();
  String _selectedCategory = 'All';
  String _selectedDifficulty = 'All';
  int _spotlightIndex = 0;

  void _shuffleSpotlight() {
    final total = widget.appState.examples.length;
    if (total <= 1) return;
    int next = _spotlightIndex;
    while (next == _spotlightIndex) {
      next = _random.nextInt(total);
    }
    setState(() => _spotlightIndex = next);
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.appState;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final spotlight = state.examples.isNotEmpty
        ? state.examples[_spotlightIndex % state.examples.length]
        : null;

    final filtered = state.examples.where((e) {
      final matchCategory =
          _selectedCategory == 'All' || e.category == _selectedCategory;
      final matchDifficulty =
          _selectedDifficulty == 'All' || e.difficulty == _selectedDifficulty;
      return matchCategory && matchDifficulty;
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        if (spotlight != null) ...[
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.45),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ExampleDetailScreen(
                      appState: state,
                      example: spotlight,
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: scheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Quick Spotlight • ${spotlight.category}',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Shuffle spotlight example',
                          visualDensity: VisualDensity.compact,
                          onPressed: _shuffleSpotlight,
                          icon: Icon(
                            Icons.shuffle_rounded,
                            size: 18,
                            color: scheme.primary,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      spotlight.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '"${spotlight.afterText}"',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
        ],
        Text(
          'Compare weak vs. strong phrasing across real speaking moments.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: ['All', ...AppConstants.exampleCategories].map((cat) {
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
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: ['All', ...AppConstants.difficulties].map((diff) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(diff),
                  selected: _selectedDifficulty == diff,
                  onSelected: (_) => setState(() => _selectedDifficulty = diff),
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
              '${filtered.length} ${filtered.length == 1 ? 'example' : 'examples'}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            if (_selectedCategory != 'All' || _selectedDifficulty != 'All')
              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedCategory = 'All';
                    _selectedDifficulty = 'All';
                  });
                },
                child: const Text('Clear filters'),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (filtered.isEmpty)
          const EmptyState(
            icon: Icons.filter_list_off_rounded,
            title: 'No matching examples',
            subtitle: 'Try selecting another category or difficulty filter.',
          )
        else
          ...filtered.map(
            (example) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ExampleCard(
                example: example,
                isBookmarked: state.isExampleBookmarked(example.id),
                onToggleBookmark: () =>
                    state.toggleExampleBookmark(example.id),
                onTap: () {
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
      ],
    );
  }
}
