import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_companion/exercises/schedule_row.dart';

void main() {
  testWidgets('ScheduleRow handles a long course name without overflow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: ScheduleRow(
              time: '09:00',
              course: 'Mobile Applications Development',
              room: 'Room 101',
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
