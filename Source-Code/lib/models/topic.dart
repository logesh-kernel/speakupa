class TopicSection {
  const TopicSection({
    required this.heading,
    required this.body,
  });

  final String heading;
  final String body;
}

class Topic {
  const Topic({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.readMinutes,
    required this.summary,
    required this.keyTakeaways,
    required this.sections,
    required this.miniExercise,
  });

  final String id;
  final String title;
  final String category;
  final String difficulty;
  final int readMinutes;
  final String summary;
  final List<String> keyTakeaways;
  final List<TopicSection> sections;
  final String miniExercise;
}
