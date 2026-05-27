import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing_quality_assurance/unit_test_app/main.dart' show MyApp;

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Load app
    await tester.pumpWidget(const MyApp());

    // Initial value
    expect(find.text('Counter: 0'), findsOneWidget);

    // Tap increment button
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Check updated value
    expect(find.text('Counter: 1'), findsOneWidget);
  });
}
