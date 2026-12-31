import 'package:material_ui/material_ui.dart';

import '../core/lessons_data.dart';
import '../core/practice_prompts.dart';
import '../models/lesson.dart';
import '../models/practice_recording.dart';
import '../theme/app_theme.dart';

class _MilestoneBadge {
  const _MilestoneBadge({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.unlocked,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool unlocked;
}

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({
    super.key,
    required this.completedLessons,
    required this.quizScores,
    required this.recordings,
    required this.totalPracticeSeconds,
    this.streakDays = 0,
    required this.onOpenLessons,
    required this.onOpenPractice,
  });

  final Set<int> completedLessons;
  final Map<int, int> quizScores;
  final List<PracticeRecording> recordings;
  final int totalPracticeSeconds;
  final int streakDays;
  final VoidCallback onOpenLessons;
  final VoidCallback onOpenPractice;

  double? _averageQuizPercent() {
    if (quizScores.isEmpty) return null;
    double totalRatio = 0;
    int counted = 0;
    for (final entry in quizScores.entries) {
      final lesson = kAllLessons.where((l) => l.number == entry.key).firstOrNull;
      if (lesson != null && lesson.quiz.isNotEmpty) {
        totalRatio += entry.value / lesson.quiz.length;
        counted++;
      }
    }
    if (counted == 0) return null;
    return (totalRatio / counted) * 100;
  }

  bool _hasPerfectQuiz() {
    for (final entry in quizScores.entries) {
      final lesson = kAllLessons.where((l) => l.number == entry.key).firstOrNull;
      if (lesson != null && entry.value == lesson.quiz.length) {
        return true;
      }
    }
    return false;
  }

  double? _averageConfidence() {
    final rated = recordings.where((r) => r.confidenceRating != null).toList();
    if (rated.isEmpty) return null;
    final sum = rated.fold<int>(0, (acc, r) => acc + r.confidenceRating!);
    return sum / rated.length;
  }

  ({String label, IconData icon, Color color})? _confidenceTrend() {
    final rated = recordings.where((r) => r.confidenceRating != null).toList();
    if (rated.length < 2) return null;
    final latest = rated[0].confidenceRating!;
    final previous = rated[1].confidenceRating!;
    if (latest > previous) {
      return (label: 'Improving', icon: Icons.trending_up_rounded, color: AppTheme.accentTeal);
    } else if (latest < previous) {
      return (label: 'Needs focus', icon: Icons.trending_down_rounded, color: AppTheme.accentAmber);
    }
    return (label: 'Steady', icon: Icons.trending_flat_rounded, color: AppTheme.brandSeed);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final totalLessons = kAllLessons.length;
    final doneCount = completedLessons.length;
    final overallProgress = totalLessons == 0 ? 0.0 : doneCount / totalLessons;
    final avgQuiz = _averageQuizPercent();
    final avgConfidence = _averageConfidence();
    final confidenceTrend = _confidenceTrend();
    final hasCleanTake = recordings.any((r) => r.fillerCount == 0);
    final totalMinutes = (totalPracticeSeconds / 60).ceil();

    final milestones = <_MilestoneBadge>[
      _MilestoneBadge(
        title: 'First Step',
        subtitle: 'Finish 1 lesson',
        icon: Icons.emoji_flags_rounded,
        color: AppTheme.brandSeed,
        unlocked: doneCount >= 1,
      ),
      _MilestoneBadge(
        title: 'Voice Ready',
        subtitle: 'Save 1 recording',
        icon: Icons.mic_rounded,
        color: AppTheme.accentTeal,
        unlocked: recordings.isNotEmpty,
      ),
      _MilestoneBadge(
        title: 'Clean Delivery',
        subtitle: '0 filler words take',
        icon: Icons.auto_awesome_rounded,
        color: AppTheme.accentAmber,
        unlocked: hasCleanTake,
      ),
      _MilestoneBadge(
        title: 'Quiz Ace',
        subtitle: '100% on any quiz',
        icon: Icons.school_rounded,
        color: AppTheme.accentViolet,
        unlocked: _hasPerfectQuiz(),
      ),
      _MilestoneBadge(
        title: 'Halfway Pro',
        subtitle: 'Finish 5 lessons',
        icon: Icons.trending_up_rounded,
        color: AppTheme.accentTeal,
        unlocked: doneCount >= 5,
      ),
      _MilestoneBadge(
        title: 'Stage Master',
        subtitle: 'Finish all 10 lessons',
        icon: Icons.workspace_premium_rounded,
        color: AppTheme.accentAmber,
        unlocked: doneCount >= totalLessons,
      ),
    ];

    final unlockedCount = milestones.where((m) => m.unlocked).length;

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
                'Your Progress',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Track your lessons, milestones, and practice history in one neat view.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),

              // 1. Hero Mastery Card
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1F447E), Color(0xFF28559A), Color(0xFF1B8A6B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.brandSeed.withValues(alpha: 0.22),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 84,
                          height: 84,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 84,
                                height: 84,
                                child: CircularProgressIndicator(
                                  value: overallProgress,
                                  strokeWidth: 8,
                                  backgroundColor: Colors.white.withValues(alpha: 0.22),
                                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                  strokeCap: StrokeCap.round,
                                ),
                              ),
                              Text(
                                '${(overallProgress * 100).round()}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  fontFeatures: [FontFeature.tabularFigures()],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doneCount == totalLessons
                                    ? 'All Lessons Complete!'
                                    : 'Speaking Mastery',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$doneCount of $totalLessons lessons completed',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$unlockedCount of ${milestones.length} milestones  •  $streakDays-day streak',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.78),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _HeroStat(
                              value: '$totalMinutes min',
                              label: 'Practice Time',
                            ),
                          ),
                          Container(
                            width: 1,
                            height: 28,
                            color: Colors.white.withValues(alpha: 0.25),
                          ),
                          Expanded(
                            child: _HeroStat(
                              value: '${recordings.length}',
                              label: 'Takes Saved',
                            ),
                          ),
                          Container(
                            width: 1,
                            height: 28,
                            color: Colors.white.withValues(alpha: 0.25),
                          ),
                          Expanded(
                            child: _HeroStat(
                              value: avgConfidence == null
                                  ? (avgQuiz == null ? '--' : '${avgQuiz.round()}%')
                                  : '${avgConfidence.toStringAsFixed(1)}/5',
                              label: avgConfidence == null ? 'Avg Quiz' : 'Confidence',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),

              // 2. 4 Core Categories Progress
              Text(
                '4 Core Categories',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: List.generate(SpeakingCategory.values.length, (i) {
                      final category = SpeakingCategory.values[i];
                      final catLessons = lessonsForCategory(category);
                      final catDone = catLessons
                          .where((l) => completedLessons.contains(l.number))
                          .length;
                      final ratio = catLessons.isEmpty ? 0.0 : catDone / catLessons.length;

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: i == SpeakingCategory.values.length - 1 ? 0 : 16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: category.color.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(category.icon, color: category.color, size: 18),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    category.title,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  '$catDone / ${catLessons.length}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: category.color,
                                    fontFeatures: const [FontFeature.tabularFigures()],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: ratio,
                                minHeight: 8,
                                backgroundColor: colors.surfaceContainerHighest,
                                valueColor: AlwaysStoppedAnimation<Color>(category.color),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 26),

              // 3. Milestones Grid
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Milestones',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppTheme.accentAmber.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '$unlockedCount/${milestones.length} unlocked',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.accentAmber,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 600 ? 3 : 2;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: milestones.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 126,
                    ),
                    itemBuilder: (context, index) {
                      final badge = milestones[index];
                      return _MilestoneCard(badge: badge);
                    },
                  );
                },
              ),
              const SizedBox(height: 26),

              // 4. All 10 Lessons Checklist
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'All 10 Lessons',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: onOpenLessons,
                    child: const Text(
                      'Open Lessons',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: List.generate(kAllLessons.length, (i) {
                    final lesson = kAllLessons[i];
                    final isDone = completedLessons.contains(lesson.number);
                    final score = quizScores[lesson.number];
                    return Column(
                      children: [
                        ListTile(
                          onTap: onOpenLessons,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          leading: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isDone
                                  ? AppTheme.accentTeal.withValues(alpha: 0.14)
                                  : lesson.category.color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: isDone
                                  ? const Icon(
                                      Icons.check_rounded,
                                      color: AppTheme.accentTeal,
                                      size: 20,
                                    )
                                  : Text(
                                      '${lesson.number}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        color: lesson.category.color,
                                      ),
                                    ),
                            ),
                          ),
                          title: Text(
                            lesson.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            '${lesson.category.shortTitle}  •  ${lesson.durationMinutes} min',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          trailing: score != null
                              ? Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: lesson.category.color.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    '$score/${lesson.quiz.length}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: lesson.category.color,
                                    ),
                                  ),
                                )
                              : Icon(
                                  isDone
                                      ? Icons.verified_rounded
                                      : Icons.radio_button_unchecked_rounded,
                                  size: 20,
                                  color: isDone
                                      ? AppTheme.accentTeal
                                      : colors.onSurfaceVariant.withValues(alpha: 0.5),
                                ),
                        ),
                        if (i < kAllLessons.length - 1)
                          Divider(
                            height: 1,
                            indent: 66,
                            endIndent: 16,
                            color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
                          ),
                      ],
                    );
                  }),
                ),
              ),
              const SizedBox(height: 26),

              // 5. Recent Practice Log
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Recent Practice Log',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        if (confidenceTrend != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: confidenceTrend.color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(confidenceTrend.icon, size: 14, color: confidenceTrend.color),
                                const SizedBox(width: 4),
                                Text(
                                  confidenceTrend.label,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: confidenceTrend.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: onOpenPractice,
                    child: const Text(
                      'Practice now',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (recordings.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                    child: Column(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.history_rounded, color: colors.primary, size: 28),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No practice sessions yet',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Record your first 20s or 30s take in the Practice Studio to see it logged here.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 14),
                        FilledButton.icon(
                          onPressed: onOpenPractice,
                          icon: const Icon(Icons.mic_rounded),
                          label: const Text('Open Practice Studio'),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...recordings.take(8).map(
                      (rec) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Card(
                          child: ListTile(
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            leading: Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: AppTheme.accentTeal.withValues(alpha: 0.13),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.graphic_eq_rounded,
                                color: AppTheme.accentTeal,
                                size: 22,
                              ),
                            ),
                            title: Text(
                              rec.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Duration ${formatDuration(rec.durationSeconds)}  •  ${rec.fillerCount} filler${rec.fillerCount == 1 ? '' : 's'}'
                                  '${rec.confidenceRating != null ? '  •  ${rec.confidenceRating}/5 conf.' : ''}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                if (rec.note != null && rec.note!.isNotEmpty) ...[
                                  const SizedBox(height: 3),
                                  Text(
                                    '"${rec.note!}"',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colors.onSurface,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: (rec.fillerCount == 0
                                        ? AppTheme.accentTeal
                                        : AppTheme.accentAmber)
                                    .withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                rec.fillerCount == 0 ? 'Clean' : '${rec.fillerCount}f',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: rec.fillerCount == 0
                                      ? AppTheme.accentTeal
                                      : AppTheme.accentAmber,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MilestoneCard extends StatelessWidget {
  const _MilestoneCard({required this.badge});

  final _MilestoneBadge badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final activeColor = badge.unlocked ? badge.color : colors.onSurfaceVariant.withValues(alpha: 0.45);

    return Card(
      color: badge.unlocked
          ? badge.color.withValues(alpha: isDark ? 0.18 : 0.07)
          : colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: badge.unlocked
              ? badge.color.withValues(alpha: 0.45)
              : (isDark ? AppTheme.darkBorder : AppTheme.lightBorder),
        ),
      ),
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
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: activeColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(badge.icon, color: activeColor, size: 20),
                ),
                Icon(
                  badge.unlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded,
                  size: 18,
                  color: activeColor,
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  badge.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: badge.unlocked ? colors.onSurface : colors.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  badge.subtitle,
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
    );
  }
}
