import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:speakupa/app.dart';

void main() {
  testWidgets('SpeakUpa Home Dashboard renders key sections and navigation', (tester) async {
    await tester.pumpWidget(const SpeakUpApp());

    expect(find.text('SpeakUpa'), findsOneWidget);
    expect(find.text('Welcome back, Speaker'), findsOneWidget);
    expect(find.text('Overcoming Stage Fright'), findsWidgets);
    expect(find.text('Start Lesson'), findsOneWidget);
    expect(find.text('Quick Practice'), findsWidgets);

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Lessons'), findsWidgets);
    expect(find.text('Practice'), findsWidgets);
    expect(find.text('Progress'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Speech Timer'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Speech Timer'), findsOneWidget);
    expect(find.text('Filler Counter'), findsOneWidget);
    expect(find.text('Cue Cards'), findsOneWidget);
    expect(find.text('Warmups'), findsOneWidget);
  });

  testWidgets('Settings opens with Dark Theme switch and participant info', (tester) async {
    await tester.pumpWidget(const SpeakUpApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Dark Theme'), findsOneWidget);
    expect(find.byType(SwitchListTile), findsOneWidget);
    expect(find.text('Light appearance is on'), findsOneWidget);
    expect(find.text('World Record Tournament App'), findsOneWidget);
    expect(find.text('Logesh P'), findsOneWidget);
    expect(find.text('2626j0671'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('Dark appearance is on'), findsOneWidget);
  });

  testWidgets('Next tip button cycles speaking tips', (tester) async {
    await tester.pumpWidget(const SpeakUpApp());

    await tester.scrollUntilVisible(
      find.text('Next'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('TIP OF THE DAY  •  1/5'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.textContaining('TIP OF THE DAY  •  2/5'), findsOneWidget);
  });

  testWidgets('Lessons tab shows 4 core categories and opens lesson detail', (tester) async {
    await tester.pumpWidget(const SpeakUpApp());

    await tester.tap(find.widgetWithText(NavigationDestination, 'Lessons'));
    await tester.pumpAndSettle();

    expect(find.text('4 Core Categories'), findsOneWidget);
    expect(find.text('Confidence & Presence'), findsWidgets);
    expect(find.text('Voice & Delivery'), findsWidgets);
    expect(find.text('Structure & Slides'), findsWidgets);
    expect(find.text('Connection & Mastery'), findsWidgets);

    // Filter to Voice & Delivery
    await tester.tap(find.text('Voice & Delivery').first);
    await tester.pumpAndSettle();
    expect(find.text('Show all'), findsOneWidget);
    expect(find.text('Eliminating Filler Words'), findsOneWidget);

    // Open Lesson 4 detail
    await tester.ensureVisible(find.text('Eliminating Filler Words'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Eliminating Filler Words'));
    await tester.pumpAndSettle();
    expect(find.text('Lesson 4 of 10'), findsOneWidget);
    expect(find.text('Why we use fillers'), findsOneWidget);

    // Mark lesson complete and confirm Home KPI updates to 1/10
    await tester.scrollUntilVisible(
      find.text('Mark Lesson Complete'),
      350,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Mark Lesson Complete'));
    await tester.pumpAndSettle();
    expect(find.text('Lesson Completed'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(NavigationDestination, 'Home'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 10 lessons completed'), findsOneWidget);

    // Check Progress tab syncs completed lesson and unlocks First Step milestone
    await tester.tap(find.widgetWithText(NavigationDestination, 'Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Your Progress'), findsOneWidget);
    expect(find.text('1 of 10 lessons completed'), findsWidgets);

    final progressScrollable = find.descendant(
      of: find.byType(ListView).last,
      matching: find.byType(Scrollable),
    ).first;

    await tester.scrollUntilVisible(
      find.text('First Step'),
      250,
      scrollable: progressScrollable,
    );
    expect(find.text('First Step'), findsOneWidget);
    expect(find.text('Voice Ready'), findsOneWidget);
    expect(find.text('Stage Master'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('All 10 Lessons'),
      250,
      scrollable: progressScrollable,
    );
    expect(find.text('All 10 Lessons'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Recent Practice Log'),
      350,
      scrollable: progressScrollable,
    );
    expect(find.text('Recent Practice Log'), findsOneWidget);
    expect(find.text('No practice sessions yet'), findsOneWidget);
  });
}
