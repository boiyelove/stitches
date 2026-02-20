// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:timesheet/main.dart';

void main() {
  testWidgets('Timesheet app loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TimesheetApp());

    // Verify that the app title is displayed.
    expect(find.text('Timesheet'), findsOneWidget);
    
    // Verify that the timer display is present.
    expect(find.text('Hours'), findsOneWidget);
    expect(find.text('Minutes'), findsOneWidget);
    expect(find.text('Seconds'), findsOneWidget);
    
    // Verify that the start button is present.
    expect(find.text('Start'), findsOneWidget);
  });
}
