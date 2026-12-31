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

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'path': path,
        'durationSeconds': durationSeconds,
        'targetSeconds': targetSeconds,
        'fillerCount': fillerCount,
        'createdAt': createdAt.toIso8601String(),
        'isWebUrl': isWebUrl,
      };

  factory PracticeRecording.fromJson(Map<String, dynamic> json) {
    return PracticeRecording(
      id: json['id'] as String? ?? 'rec_0',
      title: json['title'] as String? ?? 'Practice Take',
      path: json['path'] as String? ?? '',
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      targetSeconds: (json['targetSeconds'] as num?)?.toInt() ?? 30,
      fillerCount: (json['fillerCount'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
      isWebUrl: json['isWebUrl'] as bool? ?? false,
    );
  }
}
