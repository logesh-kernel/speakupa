import 'package:material_ui/material_ui.dart';

import '../core/lessons_data.dart';
import '../models/lesson.dart';
import '../theme/app_theme.dart';
import 'lesson_detail_screen.dart';

class LessonsScreen extends StatefulWidget {
  const LessonsScreen({
    super.key,
    required this.completedLessons,
    required this.quizScores,
    required this.onToggleComplete,
    required this.onQuizSubmitted,
    required this.onOpenPractice,
  });

  final Set<int> completedLessons;
  final Map<int, int> quizScores;
  final ValueChanged<int> onToggleComplete;
  final void Function(int lessonNumber, int score) onQuizSubmitted;
  final VoidCallback onOpenPractice;

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  SpeakingCategory? _selectedCategory;

  void _openLesson(Lesson lesson) {
    final nextIndex = kAllLessons.indexWhere((l) => l.number == lesson.number + 1);
    final nextLesson = nextIndex != -1 ? kAllLessons[nextIndex] : null;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LessonDetailScreen(
          lesson: lesson,
          isCompleted: widget.completedLessons.contains(lesson.number),
          savedQuizScore: widget.quizScores[lesson.number],
          onToggleComplete: () => widget.onToggleComplete(lesson.number),
          onQuizSubmitted: (score) => widget.onQuizSubmitted(lesson.number, score),
          onPracticeSkill: () {
            Navigator.of(context).pop();
            widget.onOpenPractice();
          },
          onOpenNextLesson: nextLesson == null
              ? null
              : () {
                  Navigator.of(context).pop();
                  _openLesson(nextLesson);
                },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completedCount = widget.completedLessons.length;
    final totalCount = kAllLessons.length;
    final progress = totalCount == 0 ? 0.0 : completedCount / totalCount;

    final visibleCategories = _selectedCategory == null
        ? SpeakingCategory.values
        : [_selectedCategory!];

    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            children: [
              // Header
              Text(
                'Lessons',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '4 core pillars, 10 practical lessons to speak clearly and confidently.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 18),

              // Overall progress card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: AppTheme.accentTeal.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.workspace_premium_rounded,
                              color: AppTheme.accentTeal,
                              size: 21,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Overall Curriculum Progress',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '$completedCount of $totalCount lessons completed',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${(progress * 100).round()}%',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.accentTeal,
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: colors.surfaceContainerHighest,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accentTeal),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 4 Core Categories Section Header
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '4 Core Categories',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  if (_selectedCategory != null)
                    TextButton.icon(
                      onPressed: () => setState(() => _selectedCategory = null),
                      icon: const Icon(Icons.close_rounded, size: 18),
                      label: const Text('Show all'),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // 4 Core Category Cards Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 620 ? 4 : 2;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: SpeakingCategory.values.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 148,
                    ),
                    itemBuilder: (context, index) {
                      final category = SpeakingCategory.values[index];
                      final categoryLessons = lessonsForCategory(category);
                      final doneCount = categoryLessons
                          .where((l) => widget.completedLessons.contains(l.number))
                          .length;
                      final isSelected = _selectedCategory == category;

                      return _CategoryCard(
                        category: category,
                        completedCount: doneCount,
                        totalCount: categoryLessons.length,
                        isSelected: isSelected,
                        onTap: () {
                          setState(() {
                            _selectedCategory = isSelected ? null : category;
                          });
                        },
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 28),

              // Grouped Lessons by Category
              ...visibleCategories.map((category) {
                final categoryLessons = lessonsForCategory(category);
                final doneCount = categoryLessons
                    .where((l) => widget.completedLessons.contains(l.number))
                    .length;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category Header Banner
                      Row(
                        children: [
                          Container(
                            width: 5,
                            height: 28,
                            decoration: BoxDecoration(
                              color: category.color,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  category.title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  category.subtitle,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: category.color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '$doneCount/${categoryLessons.length} done',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: category.color,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...categoryLessons.map(
                        (lesson) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _LessonCard(
                            lesson: lesson,
                            isCompleted: widget.completedLessons.contains(lesson.number),
                            quizScore: widget.quizScores[lesson.number],
                            onTap: () => _openLesson(lesson),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.completedCount,
    required this.totalCount,
    required this.isSelected,
    required this.onTap,
  });

  final SpeakingCategory category;
  final int completedCount;
  final int totalCount;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: isSelected
          ? category.color.withValues(alpha: isDark ? 0.22 : 0.09)
          : colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected
              ? category.color
              : (isDark ? AppTheme.darkBorder : AppTheme.lightBorder),
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: category.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(category.icon, color: category.color, size: 22),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: category.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '$completedCount/$totalCount',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: category.color,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    category.subtitle,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({
    required this.lesson,
    required this.isCompleted,
    required this.quizScore,
    required this.onTap,
  });

  final Lesson lesson;
  final bool isCompleted;
  final int? quizScore;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final badgeColor = isCompleted ? AppTheme.accentTeal : lesson.category.color;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: isCompleted
                      ? Icon(Icons.check_rounded, color: badgeColor, size: 26)
                      : Text(
                          '${lesson.number}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: badgeColor,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      lesson.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        _MetaPill(
                          icon: Icons.schedule_rounded,
                          label: '${lesson.durationMinutes} min',
                          color: colors.onSurfaceVariant,
                        ),
                        if (isCompleted)
                          const _MetaPill(
                            icon: Icons.check_circle_rounded,
                            label: 'Completed',
                            color: AppTheme.accentTeal,
                          ),
                        if (quizScore != null)
                          _MetaPill(
                            icon: Icons.quiz_rounded,
                            label: 'Quiz $quizScore/${lesson.quiz.length}',
                            color: lesson.category.color,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}
