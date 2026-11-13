import 'package:campus_companion/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('tapping the FAB increments the check-in counter', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    // Wait for the 2-second loading period.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('Check-ins today: 0'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('Check-ins today: 1'), findsOneWidget);
  });

  testWidgets('three taps on the FAB show three check-ins', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    // Wait for loading to finish.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
    }

    expect(find.text('Check-ins today: 3'), findsOneWidget);
  });

  testWidgets('the lifecycle logger is mounted only while the switch is on', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    // Finish loading so the timer is not left pending.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.byType(Card), findsNothing);

    await tester.tap(find.byType(Switch));
    await tester.pump();

    expect(find.byType(Card), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pump();

    expect(find.byType(Card), findsNothing);
  });
}
