import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:clippy/main.dart';

void main() {
  group('Navigation Tests', () {
    testWidgets('Can navigate from Welcome to Login screen', (WidgetTester tester) async {
      await tester.pumpWidget(const ClippyApp());

      // Verify we start on welcome screen
      expect(find.text('Clipboard Sync'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);

      // Tap Get Started button
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      // Verify we're now on login screen
      expect(find.text('Welcome Back'), findsOneWidget);
      expect(find.text('Sign in to sync your clipboard'), findsOneWidget);
    });

    testWidgets('Can navigate from Login to Device Management screen', (WidgetTester tester) async {
      await tester.pumpWidget(const ClippyApp());

      // Navigate to login screen
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      // Verify we're on login screen
      expect(find.text('Welcome Back'), findsOneWidget);

      // Tap Login button
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();

      // Verify we're on device management screen
      expect(find.text('My Devices'), findsOneWidget);
      expect(find.text('MacBook Pro'), findsOneWidget);
    });

    testWidgets('Can navigate to QR Code screen', (WidgetTester tester) async {
      await tester.pumpWidget(const ClippyApp());

      // Navigate through the flow
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();

      // Tap Add New Device button (which navigates to QR screen)
      await tester.tap(find.text('Add New Device'));
      await tester.pumpAndSettle();

      // Verify we're on QR code screen
      expect(find.text('Scan QR Code'), findsOneWidget);
      expect(find.text('Or Enter Code Manually'), findsOneWidget);
    });

    testWidgets('Complete navigation flow works', (WidgetTester tester) async {
      await tester.pumpWidget(const ClippyApp());

      // Test complete navigation flow
      // 1. Start on Welcome screen
      expect(find.text('Clipboard Sync'), findsOneWidget);
      
      // 2. Navigate to Login screen
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome Back'), findsOneWidget);
      
      // 3. Navigate to Device Management screen
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();
      expect(find.text('My Devices'), findsOneWidget);
      
      // 4. Navigate to QR Code screen
      await tester.tap(find.text('Add New Device'));
      await tester.pumpAndSettle();
      expect(find.text('Scan QR Code'), findsOneWidget);
      
      // 5. Navigate back to Device Management
      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();
      expect(find.text('My Devices'), findsOneWidget);
    });
  });
}
