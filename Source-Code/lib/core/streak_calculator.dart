String formatDayKey(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

int computeCurrentStreak(Set<String> activeDayKeys, {DateTime? now}) {
  if (activeDayKeys.isEmpty) return 0;

  final today = now ?? DateTime.now();
  final todayMidnight = DateTime(today.year, today.month, today.day);
  final yesterdayMidnight = todayMidnight.subtract(const Duration(days: 1));

  DateTime cursor;
  if (activeDayKeys.contains(formatDayKey(todayMidnight))) {
    cursor = todayMidnight;
  } else if (activeDayKeys.contains(formatDayKey(yesterdayMidnight))) {
    cursor = yesterdayMidnight;
  } else {
    return 0;
  }

  int streak = 0;
  while (activeDayKeys.contains(formatDayKey(cursor))) {
    streak++;
    cursor = cursor.subtract(const Duration(days: 1));
  }
  return streak;
}
