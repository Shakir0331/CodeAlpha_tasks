import 'package:flutter_test/flutter_test.dart';
import 'package:quote_generator/main.dart';

void main() {
  testWidgets('Quote Generator smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify header title exists
    expect(find.text('Daily Inspiration'), findsOneWidget);

    // Verify New Quote button exists
    expect(find.text('New Quote'), findsOneWidget);

    // Tap the shuffle button
    await tester.tap(find.text('New Quote'));
    await tester.pumpAndSettle();
  });
}
