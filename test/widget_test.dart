import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing_quality_assurance/widget_test_app/widgets/custom_form.dart';

void main() {
  testWidgets('shows error when field is empty', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CustomForm())),
    );

    await tester.tap(find.byKey(const Key('submitBtn')));
    await tester.pump();

    expect(find.text('Field cannot be empty'), findsOneWidget);
  });

  testWidgets('clears error when text is entered', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CustomForm())),
    );

    await tester.enterText(find.byKey(const Key('textField')), 'Hello');

    await tester.tap(find.byKey(const Key('submitBtn')));
    await tester.pump();

    expect(find.text('Field cannot be empty'), findsNothing);
  });
}
