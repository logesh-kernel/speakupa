import 'package:material_ui/material_ui.dart';

import '../core/lessons_data.dart';
import '../models/lesson.dart';
import '../models/speakup_preview_data.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.completedLessonsCount,
    required this.totalLessonsCount,
    this.practiceMinutes = 0,
    required this.onToggleTheme,
    required this.onOpenLessons,
    required this.onOpenPractice,
    required this.onOpenProgress,
  });

  final bool isDarkMode;
  final int completedLessonsCount;
  final int totalLessonsCount;
  final int practiceMinutes;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenLessons;
  final VoidCallback onOpenPractice;
  final VoidCallback onOpenProgress;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tipIndex = 0;

  // Placeholder streak metric wired to persistent storage in a later milestone.
  static const int _streakDays = 0;

  void _nextTip() {
    setState(() {
      _tipIndex = (_tipIndex + 1) % kDailySpeakingTips.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completedLessons = widget.completedLessonsCount;
    final totalLessons = widget.totalLessonsCount;
    final nextLesson = kAllLessons[completedLessons.clamp(0, kAllLessons.length - 1)];
    final progressValue = totalLessons == 0 ? 0.0 : completedLessons / totalLessons;

    const quickTools = <QuickPracticeItem>[
      QuickPracticeItem(
        title: 'Speech Timer',
        subtitle: '1–10 min pacing',
        icon: Icons.timer_outlined,
        accentColor: AppTheme.brandSeed,
      ),
      QuickPracticeItem(
        title: 'Filler Counter',
        subtitle: 'Track "um" & "like"',
        icon: Icons.touch_app_outlined,
        accentColor: AppTheme.accentAmber,
      ),
      QuickPracticeItem(
        title: 'Cue Cards',
        subtitle: 'Neat slide notes',
        icon: Icons.style_outlined,
        accentColor: AppTheme.accentTeal,
      ),
      QuickPracticeItem(
        title: 'Warmups',
        subtitle: '4-4-4-4 breathing',
        icon: Icons.air_rounded,
        accentColor: AppTheme.accentViolet,
      ),
    ];

    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            children: [
              // 1. Clean SaaS Top Header
              _HeaderBar(
                isDarkMode: widget.isDarkMode,
                onToggleTheme: widget.onToggleTheme,
              ),
              const SizedBox(height: 20),

              // 2. Greeting
              Text(
                'Welcome back, Speaker',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Build calm confidence in just 10 minutes a day.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),

              // 3. Hero Continue Card
              _HeroContinueCard(
                lesson: nextLesson,
                completedLessons: completedLessons,
                totalLessons: totalLessons,
                progress: progressValue,
                onStartLesson: widget.onOpenLessons,
                onQuickPractice: widget.onOpenPractice,
              ),
              const SizedBox(height: 20),

              // 4. SaaS KPI Summary Row
              Row(
                children: [
                  Expanded(
                    child: _KpiTile(
                      label: 'Lessons',
                      value: '$completedLessons/$totalLessons',
                      caption: 'Completed',
                      icon: Icons.menu_book_rounded,
                      accentColor: AppTheme.brandSeed,
                      onTap: widget.onOpenProgress,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _KpiTile(
                      label: 'Practice',
                      value: '${widget.practiceMinutes} min',
                      caption: 'Total time',
                      icon: Icons.mic_rounded,
                      accentColor: AppTheme.accentTeal,
                      onTap: widget.onOpenPractice,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _KpiTile(
                      label: 'Streak',
                      value: '$_streakDays d',
                      caption: 'Daily habit',
                      icon: Icons.local_fire_department_rounded,
                      accentColor: AppTheme.accentAmber,
                      onTap: widget.onOpenProgress,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // 5. Quick Practice Grid
              _SectionHeader(
                title: 'Quick Practice',
                subtitle: 'Pick a simple tool and start rehearsing',
                actionLabel: 'Open studio',
                onAction: widget.onOpenPractice,
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 600;
                  final crossAxisCount = isWide ? 4 : 2;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: quickTools.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 124,
                    ),
                    itemBuilder: (context, index) {
                      final item = quickTools[index];
                      return _QuickPracticeCard(
                        item: item,
                        onTap: widget.onOpenPractice,
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 24),

              // 6. Daily Speaking Tip Card
              _DailyTipCard(
                tip: kDailySpeakingTips[_tipIndex],
                tipNumber: _tipIndex + 1,
                totalTips: kDailySpeakingTips.length,
                onNextTip: _nextTip,
              ),
              const SizedBox(height: 28),

              // 7. 10-Lesson Path Preview
              _SectionHeader(
                title: 'Your 10-Lesson Path',
                subtitle: '4 core categories from nerves to confident delivery',
                actionLabel: 'See all 10',
                onAction: widget.onOpenLessons,
              ),
              const SizedBox(height: 12),
              ...kAllLessons.take(3).map(
                    (lesson) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _LessonPreviewTile(
                        lesson: lesson,
                        onTap: widget.onOpenLessons,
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

class _HeaderBar extends StatelessWidget {
  const _HeaderBar({
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF28559A), Color(0xFF3C78D8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: AppTheme.brandSeed.withValues(alpha: 0.24),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(Icons.mic_rounded, color: Colors.white, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SpeakUp',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: colors.onSurface,
                ),
              ),
              Text(
                'Public Speaking & Presentations',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Tooltip(
          message: isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
          child: Material(
            color: colors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: isDarkMode ? AppTheme.darkBorder : AppTheme.lightBorder,
              ),
            ),
            child: InkWell(
              onTap: onToggleTheme,
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 48,
                height: 48,
                child: Icon(
                  isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  color: colors.onSurface,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroContinueCard extends StatelessWidget {
  const _HeroContinueCard({
    required this.lesson,
    required this.completedLessons,
    required this.totalLessons,
    required this.progress,
    required this.onStartLesson,
    required this.onQuickPractice,
  });

  final Lesson lesson;
  final int completedLessons;
  final int totalLessons;
  final double progress;
  final VoidCallback onStartLesson;
  final VoidCallback onQuickPractice;

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1F447E), Color(0xFF28559A), Color(0xFF3972C4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.brandSeed.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned(
              right: -32,
              top: -32,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.08),
                ),
              ),
            ),
            Positioned(
              right: 40,
              bottom: -48,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.accentAmber.withValues(alpha: 0.16),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'LESSON ${lesson.number} OF $totalLessons • ${lesson.category.shortTitle.toUpperCase()}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    lesson.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    lesson.description,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.88),
                      fontSize: 15,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$completedLessons of $totalLessons lessons completed',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '$percent%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: Colors.white.withValues(alpha: 0.22),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      FilledButton.icon(
                        onPressed: onStartLesson,
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF1F447E),
                        ),
                        icon: const Icon(Icons.play_arrow_rounded, size: 22),
                        label: const Text('Start Lesson'),
                      ),
                      OutlinedButton.icon(
                        onPressed: onQuickPractice,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(color: Colors.white.withValues(alpha: 0.45)),
                          backgroundColor: Colors.white.withValues(alpha: 0.1),
                        ),
                        icon: const Icon(Icons.mic_none_rounded, size: 20),
                        label: const Text('Quick Practice'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.label,
    required this.value,
    required this.caption,
    required this.icon,
    required this.accentColor,
    required this.onTap,
  });

  final String label;
  final String value;
  final String caption;
  final IconData icon;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: accentColor, size: 20),
              ),
              const SizedBox(height: 12),
              Text(
                value,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.onSurface,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.onSurface,
                ),
              ),
              Text(
                caption,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            minimumSize: const Size(0, 40),
            padding: const EdgeInsets.symmetric(horizontal: 10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                actionLabel,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(width: 2),
              const Icon(Icons.chevron_right_rounded, size: 18),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickPracticeCard extends StatelessWidget {
  const _QuickPracticeCard({
    required this.item,
    required this.onTap,
  });

  final QuickPracticeItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: item.accentColor.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: item.accentColor, size: 22),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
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

class _DailyTipCard extends StatelessWidget {
  const _DailyTipCard({
    required this.tip,
    required this.tipNumber,
    required this.totalTips,
    required this.onNextTip,
  });

  final String tip;
  final int tipNumber;
  final int totalTips;
  final VoidCallback onNextTip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bgColor = isDark
        ? AppTheme.accentAmber.withValues(alpha: 0.12)
        : const Color(0xFFFFF8EE);
    final borderColor = AppTheme.accentAmber.withValues(alpha: isDark ? 0.35 : 0.32);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppTheme.accentAmber.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.lightbulb_rounded,
                  color: AppTheme.accentAmber,
                  size: 19,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'TIP OF THE DAY  •  $tipNumber/$totalTips',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                    color: AppTheme.accentAmber,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: onNextTip,
                style: TextButton.styleFrom(
                  foregroundColor: isDark ? Colors.amber.shade200 : const Color(0xFF9A5B13),
                  minimumSize: const Size(0, 40),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                icon: const Icon(Icons.refresh_rounded, size: 17),
                label: const Text(
                  'Next',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            tip,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.45,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonPreviewTile extends StatelessWidget {
  const _LessonPreviewTile({
    required this.lesson,
    required this.onTap,
  });

  final Lesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: lesson.category.color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    '${lesson.number}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: lesson.category.color,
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
                      '${lesson.category.title}  •  ${lesson.durationMinutes} min read',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
