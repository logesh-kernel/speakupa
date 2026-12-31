import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:speakupa/app.dart';
import 'package:speakupa/core/streak_calculator.dart';
import 'package:speakupa/services/local_storage_service.dart';

void main() {
  test('computeCurrentStreak handles empty, today, yesterday, consecutive, and broken gaps', () {
    final now = DateTime(2026, 12, 31, 12, 0);
    expect(computeCurrentStreak({}, now: now), 0);
    expect(computeCurrentStreak({'2026-12-31'}, now: now), 1);
    expect(computeCurrentStreak({'2026-12-30'}, now: now), 1);
    expect(computeCurrentStreak({'2026-12-29', '2026-12-30', '2026-12-31'}, now: now), 3);
    expect(computeCurrentStreak({'2026-12-28', '2026-12-29', '2026-12-31'}, now: now), 1);
    expect(computeCurrentStreak({'2026-12-25'}, now: now), 0);
  });

  testWidgets('HomeScreen displays live persisted streak from LocalStorageService', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await LocalStorageService.create();
    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));
    await storage.saveActiveDays({formatDayKey(yesterday), formatDayKey(today)});

    final hydrated = storage.loadState();
    await tester.pumpWidget(SpeakUpApp(storage: storage, initialState: hydrated));
    await tester.pumpAndSettle();

    expect(find.text('2 d'), findsOneWidget);
  });
}
