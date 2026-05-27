import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing_quality_assurance/widget_test_app/widgets/custom_form.dart';

void main() {
  testWidgets('shows error when field is empty', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CustomForm())),
    );

    // Tap submit button without entering text
    await tester.tap(find.byKey(const Key('submitBtn')));
    await tester.pump();

    // Expect error message
    expect(find.text('Field cannot be empty'), findsOneWidget);
  });

  testWidgets('clears error when text is entered', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CustomForm())),
    );

    // Tap submit first (to generate error)
    await tester.tap(find.byKey(const Key('submitBtn')));
    await tester.pump();

    // Enter text
    await tester.enterText(find.byKey(const Key('textField')), 'Hello');
    await tester.tap(find.byKey(const Key('submitBtn')));
    await tester.pump();

    // Error should disappear
    expect(find.text('Field cannot be empty'), findsNothing);
  });
}
