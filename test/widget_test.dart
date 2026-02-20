import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:clippy/main.dart';

void main() {
  testWidgets('Welcome screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const ClippyApp());

    expect(find.text('Clipboard Sync'), findsOneWidget);
    expect(find.text('Seamlessly sync your clipboard across all your devices.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.byIcon(Icons.sync), findsOneWidget);
  });
}
