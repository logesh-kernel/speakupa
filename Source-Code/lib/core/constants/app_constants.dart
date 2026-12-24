import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  static const String appName = 'Speakupa';
  static const String appTagline = 'Study, compare, and practice public speaking';

  // Storage keys
  static const String keyStudiedTopics = 'studied_topics';
  static const String keyBookmarkedTopics = 'bookmarked_topics';
  static const String keyBookmarkedExamples = 'bookmarked_examples';
  static const String keyCheckedChecklist = 'checked_checklist';
  static const String keyRecentSearches = 'recent_searches';
  static const String keyPracticeSessions = 'practice_sessions';
  static const String keyThemeMode = 'theme_mode';
  static const String keyOutlineFields = 'speech_outline_fields';

  static const int maxRecentSearches = 8;

  // Categories
  static const List<String> topicCategories = [
    'Fundamentals',
    'Structure',
    'Vocal Delivery',
    'Body Language',
    'Overcoming Anxiety',
    'Q&A & Impromptu',
  ];

  static const List<String> exampleCategories = [
    'Opening Hooks',
    'Transitions',
    'Storytelling',
    'Closing Calls-to-Action',
    'Impromptu Responses',
    'Handling Q&A',
  ];

  static const List<String> checklistPhases = [
    'Before You Speak',
    'Opening',
    'During the Talk',
    'Closing & Q&A',
  ];

  static const List<String> difficulties = [
    'Beginner',
    'Intermediate',
    'Advanced',
  ];

  static IconData iconForCategory(String category) {
    switch (category) {
      case 'Fundamentals':
        return Icons.menu_book_rounded;
      case 'Structure':
        return Icons.account_tree_rounded;
      case 'Vocal Delivery':
        return Icons.record_voice_over_rounded;
      case 'Body Language':
        return Icons.accessibility_new_rounded;
      case 'Overcoming Anxiety':
        return Icons.self_improvement_rounded;
      case 'Q&A & Impromptu':
        return Icons.forum_rounded;
      case 'Opening Hooks':
        return Icons.bolt_rounded;
      case 'Transitions':
        return Icons.compare_arrows_rounded;
      case 'Storytelling':
        return Icons.auto_stories_rounded;
      case 'Closing Calls-to-Action':
        return Icons.flag_rounded;
      case 'Impromptu Responses':
        return Icons.timer_rounded;
      case 'Handling Q&A':
        return Icons.question_answer_rounded;
      default:
        return Icons.mic_rounded;
    }
  }
}
