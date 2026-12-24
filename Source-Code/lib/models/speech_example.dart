class SpeechExample {
  const SpeechExample({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.context,
    required this.beforeText,
    required this.afterText,
    required this.whyItWorks,
    required this.tags,
  });

  final String id;
  final String title;
  final String category;
  final String difficulty;
  final String context;
  final String beforeText;
  final String afterText;
  final String whyItWorks;
  final List<String> tags;
}
