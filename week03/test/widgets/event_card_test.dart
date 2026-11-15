import 'package:campus_companion/models/event.dart';
import 'package:campus_companion/widgets/event_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final event = Event(
    id: 'x',
    title: 'Flutter study group',
    start: DateTime(2026, 10, 14, 16),
    venue: Venue.technology,
    description: 'Layouts and constraints.',
  );

  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  testWidgets('shows date, title, venue and description', (tester) async {
    await tester.pumpWidget(wrap(EventCard(event: event)));

    expect(find.text('14'), findsOneWidget);
    expect(find.text('Oct'), findsOneWidget);
    expect(find.text('Flutter study group'), findsOneWidget);
    expect(find.text('Layouts and constraints.'), findsOneWidget);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is RichText &&
            w.text.toPlainText() == 'Technology faculty · Amist Kilo',
      ),
      findsOneWidget,
    );
  });

  testWidgets('shows a Free chip only for free events', (tester) async {
    await tester.pumpWidget(wrap(EventCard(event: event)));
    expect(find.text('Free'), findsOneWidget);

    await tester.pumpWidget(
      wrap(EventCard(event: event.copyWith(isFree: false))),
    );
    expect(find.text('Free'), findsNothing);
  });

  testWidgets('a very long title does not overflow', (tester) async {
    final long = event.copyWith(title: 'A very long title ' * 10);

    await tester.pumpWidget(
      wrap(SizedBox(width: 320, child: EventCard(event: long))),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('shows Today badge when event starts today', (tester) async {
    await tester.pumpWidget(
      wrap(EventCard(event: event, now: DateTime(2026, 10, 14, 9))),
    );

    expect(find.text('Today'), findsOneWidget);
  });

  testWidgets('does not show Today badge when event is tomorrow', (
    tester,
  ) async {
    final tomorrowEvent = event.copyWith(start: DateTime(2026, 10, 15, 16));

    await tester.pumpWidget(
      wrap(EventCard(event: tomorrowEvent, now: DateTime(2026, 10, 14, 9))),
    );

    expect(find.text('Today'), findsNothing);
  });
}
