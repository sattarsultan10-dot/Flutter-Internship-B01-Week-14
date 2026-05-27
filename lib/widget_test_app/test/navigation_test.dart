import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing_quality_assurance/widget_test_app/main.dart';

void main() {
  testWidgets('Navigation works correctly', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byKey(const Key("navButton")));
    await tester.pumpAndSettle();

    expect(find.text("Second Screen"), findsOneWidget);
  });
}
