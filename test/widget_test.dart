import 'package:flutter_test/flutter_test.dart';

import 'package:downloader/main.dart';

void main() {
  testWidgets('Downloader app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DownloaderApp());

    // Verify that our app loads with the Downloads title.
    expect(find.text('Downloads'), findsOneWidget);
    
    // Verify that we have navigation elements (allowing multiple instances)
    expect(find.text('Active'), findsWidgets);
    expect(find.text('Completed'), findsWidgets);
    expect(find.text('Settings'), findsWidgets);
    
    // Verify we have some download items
    expect(find.text('Document.pdf'), findsOneWidget);
  });
}
