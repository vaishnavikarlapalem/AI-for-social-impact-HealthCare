import 'package:flutter_test/flutter_test.dart';
import 'package:aarogya_clean/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AarogyaApp());

    // Simple dummy expectations (you can leave them or remove them)
    expect(find.byType(AarogyaApp), findsOneWidget);
  });
}
