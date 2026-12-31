import 'package:material_ui/material_ui.dart';

class LessonSummary {
  const LessonSummary({
    required this.number,
    required this.module,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.icon,
  });

  final int number;
  final String module;
  final String title;
  final String description;
  final int durationMinutes;
  final IconData icon;
}

class QuickPracticeItem {
  const QuickPracticeItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
}

const List<LessonSummary> kLessonSummaries = [
  LessonSummary(
    number: 1,
    module: 'Foundations',
    title: 'Overcoming Stage Fright',
    description: 'Calm your nerves with simple breathing and a steady stance.',
    durationMinutes: 4,
    icon: Icons.self_improvement_rounded,
  ),
  LessonSummary(
    number: 2,
    module: 'Foundations',
    title: 'Posture, Presence & Eye Contact',
    description: 'Stand tall, move with purpose, and connect with every corner.',
    durationMinutes: 5,
    icon: Icons.accessibility_new_rounded,
  ),
  LessonSummary(
    number: 3,
    module: 'Voice & Delivery',
    title: 'Vocal Clarity, Pace & Pauses',
    description: 'Find your ideal speaking speed and use calm 2-second pauses.',
    durationMinutes: 5,
    icon: Icons.record_voice_over_rounded,
  ),
  LessonSummary(
    number: 4,
    module: 'Voice & Delivery',
    title: 'Eliminating Filler Words',
    description: 'Spot "um", "uh", and "like" and replace them with clean silence.',
    durationMinutes: 4,
    icon: Icons.graphic_eq_rounded,
  ),
  LessonSummary(
    number: 5,
    module: 'Structure',
    title: 'Structuring a Winning Speech',
    description: 'Build a clear Hook → Rule of 3 Points → Memorable Close.',
    durationMinutes: 6,
    icon: Icons.account_tree_rounded,
  ),
  LessonSummary(
    number: 6,
    module: 'Structure',
    title: 'Strong Openings & Closes',
    description: 'Grab attention fast and finish with a clear call to action.',
    durationMinutes: 5,
    icon: Icons.flag_rounded,
  ),
  LessonSummary(
    number: 7,
    module: 'Presentations',
    title: 'Designing Clean, Neat Slides',
    description: 'Keep one idea per slide with big text and zero clutter.',
    durationMinutes: 5,
    icon: Icons.slideshow_rounded,
  ),
  LessonSummary(
    number: 8,
    module: 'Presentations',
    title: 'Storytelling & Engagement',
    description: 'Turn dry facts into relatable stories your audience remembers.',
    durationMinutes: 6,
    icon: Icons.auto_stories_rounded,
  ),
  LessonSummary(
    number: 9,
    module: 'Q&A & Polish',
    title: 'Handling Q&A & Tough Moments',
    description: 'Listen, pause, reframe, and answer questions with poise.',
    durationMinutes: 5,
    icon: Icons.question_answer_rounded,
  ),
  LessonSummary(
    number: 10,
    module: 'Mastery',
    title: 'Full Presentation Rehearsal',
    description: 'Run an end-to-end timed check before you take the stage.',
    durationMinutes: 7,
    icon: Icons.verified_rounded,
  ),
];

const List<String> kDailySpeakingTips = [
  'Pause for 2 full seconds before your opening sentence. Calm silence makes you look confident and immediately holds attention.',
  'Speak slightly slower than normal conversation—your audience needs a moment to absorb each new idea.',
  'Keep every slide to one clear idea with large text. If your audience is reading a paragraph, they stop listening to you.',
  'When you feel the urge to say "um" or "like", gently close your mouth and take a quiet breath instead.',
  'End your talk with a clear takeaway or question—never trail off with "so yeah, that is all."',
];
