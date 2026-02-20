// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:toolbox/main.dart';

void main() {
  testWidgets('App loads home screen with tools', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ToolboxApp());

    // Verify that our home screen loads with tool cards
    expect(find.text('Toolbox'), findsOneWidget);
    expect(find.text('SMTP Test'), findsOneWidget);
    expect(find.text('DKIM Checker'), findsOneWidget);
    expect(find.text('IMAP Test'), findsOneWidget);
  });
}
