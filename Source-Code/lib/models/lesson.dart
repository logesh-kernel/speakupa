import 'package:material_ui/material_ui.dart';

enum SpeakingCategory {
  confidence(
    id: 'confidence',
    title: 'Confidence & Presence',
    shortTitle: 'Confidence',
    subtitle: 'Calm nerves & command the room',
    icon: Icons.self_improvement_rounded,
    color: Color(0xFF28559A),
  ),
  voice(
    id: 'voice',
    title: 'Voice & Delivery',
    shortTitle: 'Voice',
    subtitle: 'Speak clearly, calmly & naturally',
    icon: Icons.record_voice_over_rounded,
    color: Color(0xFF1B8A6B),
  ),
  structure(
    id: 'structure',
    title: 'Structure & Slides',
    shortTitle: 'Structure',
    subtitle: 'Organize talks & design neat slides',
    icon: Icons.slideshow_rounded,
    color: Color(0xFFE08E36),
  ),
  connection(
    id: 'connection',
    title: 'Connection & Mastery',
    shortTitle: 'Mastery',
    subtitle: 'Engage crowds & handle Q&A',
    icon: Icons.auto_stories_rounded,
    color: Color(0xFF6B5CE7),
  );

  const SpeakingCategory({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final String shortTitle;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class LessonSection {
  const LessonSection({
    required this.heading,
    required this.bullets,
    this.tip,
  });

  final String heading;
  final List<String> bullets;
  final String? tip;
}

class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class Lesson {
  const Lesson({
    required this.number,
    required this.category,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.icon,
    required this.objective,
    required this.sections,
    required this.doList,
    required this.dontList,
    required this.practiceExercise,
    required this.quiz,
  });

  final int number;
  final SpeakingCategory category;
  final String title;
  final String description;
  final int durationMinutes;
  final IconData icon;
  final String objective;
  final List<LessonSection> sections;
  final List<String> doList;
  final List<String> dontList;
  final String practiceExercise;
  final List<QuizQuestion> quiz;
}
