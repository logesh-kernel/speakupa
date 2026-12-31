class PracticePrompt {
  const PracticePrompt({
    required this.category,
    required this.text,
    required this.suggestedSeconds,
  });

  final String category;
  final String text;
  final int suggestedSeconds;
}

const List<int> kTimerPresetSeconds = [20, 30, 60, 120, 180, 300];

const List<PracticePrompt> kPracticePrompts = [
  PracticePrompt(
    category: 'Quick Intro',
    text: 'Introduce yourself and share one thing you enjoy doing in 20 seconds.',
    suggestedSeconds: 20,
  ),
  PracticePrompt(
    category: 'Elevator Pitch',
    text: 'Explain your favorite app, book, or hobby and why someone should try it.',
    suggestedSeconds: 30,
  ),
  PracticePrompt(
    category: 'Opinion',
    text: 'What is one small daily habit that makes a big difference in life?',
    suggestedSeconds: 30,
  ),
  PracticePrompt(
    category: 'Storytelling',
    text: 'Share a short story about a mistake that taught you a useful lesson.',
    suggestedSeconds: 60,
  ),
  PracticePrompt(
    category: 'Presentation',
    text: 'Give a 3-point overview of a topic you know well with a clear closing line.',
    suggestedSeconds: 120,
  ),
  PracticePrompt(
    category: 'Q&A Drill',
    text: 'Answer calmly: "Why should our team choose your idea over other options?"',
    suggestedSeconds: 30,
  ),
];

String formatDuration(int totalSeconds) {
  final clamped = totalSeconds < 0 ? 0 : totalSeconds;
  final minutes = clamped ~/ 60;
  final seconds = clamped % 60;
  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

String formatPresetLabel(int seconds) {
  if (seconds < 60) {
    return '${seconds}s';
  }
  return '${seconds ~/ 60} min';
}
