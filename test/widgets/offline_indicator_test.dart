import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:repairs/providers/connectivity_provider.dart';
import 'package:repairs/widgets/offline_indicator.dart';

void main() {
  testWidgets('OfflineIndicator shows when offline',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          connectivityProvider.overrideWith(
            (ref) => Stream.value(false),
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: OfflineIndicator(),
          ),
        ),
      ),
    );

    await tester.pump();

    expect(find.text('Offline Mode'), findsOneWidget);
    expect(find.byIcon(Icons.cloud_off), findsOneWidget);
  });

  testWidgets('OfflineIndicator hides when online',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          connectivityProvider.overrideWith(
            (ref) => Stream.value(true),
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: OfflineIndicator(),
          ),
        ),
      ),
    );

    await tester.pump();

    expect(find.text('Offline Mode'), findsNothing);
  });
}
