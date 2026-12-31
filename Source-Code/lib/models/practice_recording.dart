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
    this.confidenceRating,
    this.note,
  });

  final String id;
  final String title;
  final String path;
  final int durationSeconds;
  final int targetSeconds;
  final int fillerCount;
  final DateTime createdAt;
  final bool isWebUrl;
  final int? confidenceRating;
  final String? note;

  PracticeRecording copyWith({
    String? id,
    String? title,
    String? path,
    int? durationSeconds,
    int? targetSeconds,
    int? fillerCount,
    DateTime? createdAt,
    bool? isWebUrl,
    int? confidenceRating,
    String? note,
  }) {
    return PracticeRecording(
      id: id ?? this.id,
      title: title ?? this.title,
      path: path ?? this.path,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      targetSeconds: targetSeconds ?? this.targetSeconds,
      fillerCount: fillerCount ?? this.fillerCount,
      createdAt: createdAt ?? this.createdAt,
      isWebUrl: isWebUrl ?? this.isWebUrl,
      confidenceRating: confidenceRating ?? this.confidenceRating,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'path': path,
        'durationSeconds': durationSeconds,
        'targetSeconds': targetSeconds,
        'fillerCount': fillerCount,
        'createdAt': createdAt.toIso8601String(),
        'isWebUrl': isWebUrl,
        if (confidenceRating != null) 'confidenceRating': confidenceRating,
        if (note != null && note!.trim().isNotEmpty) 'note': note!.trim(),
      };

  factory PracticeRecording.fromJson(Map<String, dynamic> json) {
    final rawRating = (json['confidenceRating'] as num?)?.toInt();
    final clampedRating =
        (rawRating != null && rawRating >= 1 && rawRating <= 5) ? rawRating : null;
    final rawNote = (json['note'] as String?)?.trim();
    return PracticeRecording(
      id: json['id'] as String? ?? 'rec_0',
      title: json['title'] as String? ?? 'Practice Take',
      path: json['path'] as String? ?? '',
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      targetSeconds: (json['targetSeconds'] as num?)?.toInt() ?? 30,
      fillerCount: (json['fillerCount'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
      isWebUrl: json['isWebUrl'] as bool? ?? false,
      confidenceRating: clampedRating,
      note: (rawNote != null && rawNote.isNotEmpty) ? rawNote : null,
    );
  }
}
