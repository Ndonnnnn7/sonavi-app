import 'package:flutter_test/flutter_test.dart';
import 'package:sonavi_application/main.dart';

void main() {
  testWidgets('Sonavi AI home screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const SonaviApp());

    expect(find.text('Sonavi AI'), findsOneWidget);
    expect(find.text('Tap to Start\nMonitoring'), findsOneWidget);
    expect(
      find.text('AI will automatically detect Indoor\nand Outdoor Sounds'),
      findsOneWidget,
    );
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
  });
}