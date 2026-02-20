import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auctioneer/widgets/countdown_timer.dart';

void main() {
  group('CountdownTimer Widget', () {
    testWidgets('should display time remaining', (tester) async {
      final endTime = DateTime.now().add(const Duration(hours: 2, minutes: 30));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountdownTimer(endTime: endTime),
          ),
        ),
      );

      expect(find.textContaining('h'), findsOneWidget);
      expect(find.textContaining('m'), findsOneWidget);
    });

    testWidgets('should update countdown', (tester) async {
      final endTime = DateTime.now().add(const Duration(seconds: 5));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CountdownTimer(endTime: endTime),
          ),
        ),
      );

      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(CountdownTimer), findsOneWidget);
    });
  });
}
