import 'package:material_ui/material_ui.dart';

class WarmupDrill {
  const WarmupDrill({
    required this.title,
    required this.category,
    required this.instruction,
    required this.phrase,
    required this.seconds,
    required this.icon,
  });

  final String title;
  final String category;
  final String instruction;
  final String phrase;
  final int seconds;
  final IconData icon;
}

const List<WarmupDrill> kWarmupDrills = [
  WarmupDrill(
    title: 'Crisp Consonants',
    category: 'Articulation',
    instruction: 'Say it slowly first, then slightly faster with crisp word endings.',
    phrase: 'Red leather, yellow leather. Unique New York, you know you need unique New York.',
    seconds: 20,
    icon: Icons.record_voice_over_rounded,
  ),
  WarmupDrill(
    title: 'Lip & Jaw Loosen',
    category: 'Vocal',
    instruction: 'Hum softly from low to high, then gently sigh out on "ahhh".',
    phrase: 'Mmm → Nnn → Ahhh (keep your jaw relaxed and shoulders dropped).',
    seconds: 20,
    icon: Icons.graphic_eq_rounded,
  ),
  WarmupDrill(
    title: 'Power Pause Drill',
    category: 'Pacing',
    instruction: 'Read aloud and count "one, two" silently at every slash mark.',
    phrase: 'Good speakers rush. / Great speakers breathe. / Pause, smile, and let your words land.',
    seconds: 30,
    icon: Icons.pause_circle_outline_rounded,
  ),
];
