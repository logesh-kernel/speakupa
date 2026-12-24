class PracticePrompt {
  const PracticePrompt({
    required this.id,
    required this.prompt,
    required this.category,
    required this.suggestedSeconds,
    required this.hint,
  });

  final String id;
  final String prompt;
  final String category;
  final int suggestedSeconds;
  final String hint;
}
