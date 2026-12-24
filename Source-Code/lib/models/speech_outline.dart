class SpeechOutline {
  const SpeechOutline({
    this.title = '',
    this.hook = '',
    this.point1 = '',
    this.point2 = '',
    this.point3 = '',
    this.close = '',
  });

  final String title;
  final String hook;
  final String point1;
  final String point2;
  final String point3;
  final String close;

  bool get isEmpty =>
      title.trim().isEmpty &&
      hook.trim().isEmpty &&
      point1.trim().isEmpty &&
      point2.trim().isEmpty &&
      point3.trim().isEmpty &&
      close.trim().isEmpty;

  String toFormattedText() {
    final buffer = StringBuffer();
    if (title.trim().isNotEmpty) {
      buffer.writeln('Talk Title: ${title.trim()}');
      buffer.writeln();
    }
    if (hook.trim().isNotEmpty) {
      buffer.writeln('Opening Hook:\n${hook.trim()}');
      buffer.writeln();
    }
    final points = [point1.trim(), point2.trim(), point3.trim()]
        .where((p) => p.isNotEmpty)
        .toList();
    if (points.isNotEmpty) {
      buffer.writeln('Key Points:');
      for (var i = 0; i < points.length; i++) {
        buffer.writeln('${i + 1}. ${points[i]}');
      }
      buffer.writeln();
    }
    if (close.trim().isNotEmpty) {
      buffer.writeln('Closing Call-to-Action:\n${close.trim()}');
    }
    return buffer.toString().trim();
  }
}
