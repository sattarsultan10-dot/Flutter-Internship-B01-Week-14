import 'package:flutter_test/flutter_test.dart';
import 'package:testing_quality_assurance/widget_test_app/main.dart';

void main() {
  testWidgets('State updates after button tap', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text("Hello"), findsOneWidget);

    await tester.tap(find.text("Click Me"));
    await tester.pump();

    expect(find.text("Button Clicked"), findsOneWidget);
  });
}
