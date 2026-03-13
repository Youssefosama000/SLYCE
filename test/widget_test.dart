import 'package:flutter_test/flutter_test.dart';
import 'package:slyce/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SlyceApp());
    expect(find.byType(SlyceApp), findsOneWidget);
  });
}
