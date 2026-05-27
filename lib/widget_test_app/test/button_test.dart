import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing_quality_assurance/widget_test_app/widgets/custom_button.dart';

void main() {
  testWidgets('Button tap calls callback', (tester) async {
    bool tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: CustomButton(
          text: "Test",
          onPressed: () {
            tapped = true;
          },
        ),
      ),
    );

    await tester.tap(find.text("Test"));
    await tester.pump();

    expect(tapped, true);
  });
}
