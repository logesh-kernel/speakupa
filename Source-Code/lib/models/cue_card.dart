class CueCard {
  const CueCard({
    required this.id,
    required this.title,
    required this.bullets,
    this.targetSeconds = 30,
  });

  final String id;
  final String title;
  final List<String> bullets;
  final int targetSeconds;

  CueCard copyWith({
    String? id,
    String? title,
    List<String>? bullets,
    int? targetSeconds,
  }) {
    return CueCard(
      id: id ?? this.id,
      title: title ?? this.title,
      bullets: bullets ?? this.bullets,
      targetSeconds: targetSeconds ?? this.targetSeconds,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'bullets': bullets.take(3).toList(),
        'targetSeconds': targetSeconds,
      };

  factory CueCard.fromJson(Map<String, dynamic> json) {
    final rawBullets = json['bullets'];
    final parsedBullets = <String>[];
    if (rawBullets is List) {
      for (final b in rawBullets.take(3)) {
        final text = b.toString().trim();
        if (text.isNotEmpty) parsedBullets.add(text);
      }
    }
    return CueCard(
      id: json['id'] as String? ?? 'card_0',
      title: json['title'] as String? ?? 'Untitled Card',
      bullets: parsedBullets,
      targetSeconds: (json['targetSeconds'] as num?)?.toInt() ?? 30,
    );
  }
}

const List<CueCard> kStarterCueCards = [
  CueCard(
    id: 'starter_1',
    title: 'Opening Hook',
    bullets: [
      'Pause 2 seconds and smile',
      'Ask one relatable question',
      'State your main promise',
    ],
    targetSeconds: 20,
  ),
  CueCard(
    id: 'starter_2',
    title: 'Core Point & Example',
    bullets: [
      'Share the key idea simply',
      'Give one quick real story',
      'Highlight why it matters',
    ],
    targetSeconds: 45,
  ),
  CueCard(
    id: 'starter_3',
    title: 'Memorable Close',
    bullets: [
      'Recap in one crisp line',
      'Give one clear next step',
      'Smile and say thank you',
    ],
    targetSeconds: 20,
  ),
];
