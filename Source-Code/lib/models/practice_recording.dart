class PracticeRecording {
  const PracticeRecording({
    required this.id,
    required this.title,
    required this.path,
    required this.durationSeconds,
    required this.targetSeconds,
    required this.fillerCount,
    required this.createdAt,
    this.isWebUrl = false,
  });

  final String id;
  final String title;
  final String path;
  final int durationSeconds;
  final int targetSeconds;
  final int fillerCount;
  final DateTime createdAt;
  final bool isWebUrl;
}
