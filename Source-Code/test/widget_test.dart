import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('SpeakUp Home Dashboard renders key sections and navigation', (tester) async {
    await tester.pumpWidget(const SpeakUpApp());

    expect(find.text('SpeakUp'), findsOneWidget);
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

  testWidgets('Theme toggle switches between light and dark mode', (tester) async {
    await tester.pumpWidget(const SpeakUpApp());

    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
    await tester.tap(find.byIcon(Icons.dark_mode_rounded));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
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

  testWidgets('Tapping Lessons tab displays the 10-lesson path', (tester) async {
    await tester.pumpWidget(const SpeakUpApp());

    await tester.tap(find.widgetWithText(NavigationDestination, 'Lessons'));
    await tester.pumpAndSettle();
    expect(find.text('10-Lesson Path'), findsOneWidget);
    expect(find.text('Overcoming Stage Fright'), findsWidgets);
  });
}
