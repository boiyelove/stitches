import 'package:flutter_test/flutter_test.dart';
import 'package:legal_village/main.dart';

void main() {
  testWidgets('Legal Village app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const LegalVillageApp());

    // Verify that the welcome screen is displayed
    expect(find.text('Welcome to Pro Bono Connect'), findsOneWidget);
    expect(find.text('I need legal help'), findsOneWidget);
    expect(find.text('I want to offer legal help'), findsOneWidget);
  });
}
