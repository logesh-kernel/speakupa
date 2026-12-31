import 'package:material_ui/material_ui.dart';

import '../models/lesson.dart';
import '../theme/app_theme.dart';

class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({
    super.key,
    required this.lesson,
    required this.isCompleted,
    required this.savedQuizScore,
    required this.onToggleComplete,
    required this.onQuizSubmitted,
    required this.onPracticeSkill,
    this.onOpenNextLesson,
  });

  final Lesson lesson;
  final bool isCompleted;
  final int? savedQuizScore;
  final VoidCallback onToggleComplete;
  final ValueChanged<int> onQuizSubmitted;
  final VoidCallback onPracticeSkill;
  final VoidCallback? onOpenNextLesson;

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  late bool _isCompleted;
  final Map<int, int> _selectedAnswers = {};

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.isCompleted;
  }

  void _handleToggleComplete() {
    widget.onToggleComplete();
    setState(() {
      _isCompleted = !_isCompleted;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isCompleted
              ? 'Lesson ${widget.lesson.number} marked complete!'
              : 'Lesson ${widget.lesson.number} marked incomplete.',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _selectQuizOption(int questionIndex, int optionIndex) {
    setState(() {
      _selectedAnswers[questionIndex] = optionIndex;
    });
    if (_selectedAnswers.length == widget.lesson.quiz.length) {
      int score = 0;
      for (var i = 0; i < widget.lesson.quiz.length; i++) {
        if (_selectedAnswers[i] == widget.lesson.quiz[i].correctIndex) {
          score++;
        }
      }
      widget.onQuizSubmitted(score);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final category = lesson.category;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Lesson ${lesson.number} of 10'),
        actions: [
          if (_isCompleted)
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.check_circle_rounded, color: AppTheme.accentTeal),
            ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                // Hero Lesson Header
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: category.color.withValues(alpha: isDark ? 0.2 : 0.08),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: category.color.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: category.color,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              category.title.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          Text(
                            '${lesson.durationMinutes} min read',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        lesson.title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        lesson.objective,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          height: 1.45,
                          color: colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Content Sections
                ...lesson.sections.map(
                  (section) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              section.heading,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...section.bullets.map(
                              (bullet) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 7),
                                      child: Container(
                                        width: 7,
                                        height: 7,
                                        decoration: BoxDecoration(
                                          color: category.color,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        bullet,
                                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (section.tip != null) ...[
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppTheme.accentAmber.withValues(alpha: isDark ? 0.14 : 0.1),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(
                                      Icons.lightbulb_rounded,
                                      color: AppTheme.accentAmber,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        section.tip!,
                                        style: theme.textTheme.bodyMedium?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          height: 1.35,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Do / Don't Comparison
                LayoutBuilder(
                  builder: (context, constraints) {
                    final doCard = _DoDontCard(
                      title: 'Do',
                      items: lesson.doList,
                      isPositive: true,
                    );
                    final dontCard = _DoDontCard(
                      title: "Don't",
                      items: lesson.dontList,
                      isPositive: false,
                    );

                    if (constraints.maxWidth >= 600) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: doCard),
                          const SizedBox(width: 12),
                          Expanded(child: dontCard),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        doCard,
                        const SizedBox(height: 12),
                        dontCard,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Try It Right Now Exercise
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.mic_rounded, color: category.color, size: 22),
                            const SizedBox(width: 8),
                            Text(
                              'Try It Right Now',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          lesson.practiceExercise,
                          style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
                        ),
                        const SizedBox(height: 14),
                        OutlinedButton.icon(
                          onPressed: widget.onPracticeSkill,
                          icon: const Icon(Icons.timer_outlined),
                          label: const Text('Practice This Skill'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Mini-Quiz
                Text(
                  'Quick Check',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tap an answer to check your understanding.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                ...List.generate(lesson.quiz.length, (qIndex) {
                  final question = lesson.quiz[qIndex];
                  final selected = _selectedAnswers[qIndex];
                  final answered = selected != null;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Q${qIndex + 1}. ${question.question}',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...List.generate(question.options.length, (oIndex) {
                              final isThisSelected = selected == oIndex;
                              final isCorrectOption = oIndex == question.correctIndex;
                              Color borderColor = isDark ? AppTheme.darkBorder : AppTheme.lightBorder;
                              Color fillColor = Colors.transparent;

                              if (answered) {
                                if (isCorrectOption) {
                                  borderColor = AppTheme.accentTeal;
                                  fillColor = AppTheme.accentTeal.withValues(alpha: 0.12);
                                } else if (isThisSelected && !isCorrectOption) {
                                  borderColor = Colors.redAccent;
                                  fillColor = Colors.redAccent.withValues(alpha: 0.1);
                                }
                              }

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: InkWell(
                                  onTap: () => _selectQuizOption(qIndex, oIndex),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                    decoration: BoxDecoration(
                                      color: fillColor,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: borderColor,
                                        width: (answered && (isCorrectOption || isThisSelected)) ? 1.8 : 1,
                                      ),
                                    ),
                                    child: Text(
                                      question.options[oIndex],
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        fontWeight: (answered && isCorrectOption)
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                            if (answered)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  selected == question.correctIndex
                                      ? 'Great! ${question.explanation}'
                                      : 'Not quite. ${question.explanation}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: selected == question.correctIndex
                                        ? AppTheme.accentTeal
                                        : colors.error,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),

                // Mark Complete CTA
                FilledButton.icon(
                  onPressed: _handleToggleComplete,
                  style: FilledButton.styleFrom(
                    backgroundColor: _isCompleted ? AppTheme.accentTeal : category.color,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(54),
                  ),
                  icon: Icon(
                    _isCompleted ? Icons.check_circle_rounded : Icons.done_all_rounded,
                  ),
                  label: Text(
                    _isCompleted ? 'Lesson Completed' : 'Mark Lesson Complete',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                ),
                if (widget.onOpenNextLesson != null) ...[
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: widget.onOpenNextLesson,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: Text('Next: Lesson ${lesson.number + 1}'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DoDontCard extends StatelessWidget {
  const _DoDontCard({
    required this.title,
    required this.items,
    required this.isPositive,
  });

  final String title;
  final List<String> items;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = isPositive ? AppTheme.accentTeal : const Color(0xFFD9534F);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: isDark ? 0.14 : 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isPositive ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: accent,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                '• $item',
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
