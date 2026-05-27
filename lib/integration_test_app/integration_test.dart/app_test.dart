import 'dart:nativewrappers/_internal/vm/bin/vmservice_io.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Complete app flow test', (tester) async {
    // Start App
    app.main();
    await tester.pumpAndSettle();

    // ---------------- LOGIN FLOW ----------------

    await tester.enterText(
      find.byKey(const Key("loginEmail")),
      "test@gmail.com",
    );

    await tester.enterText(find.byKey(const Key("loginPassword")), "123456");

    await tester.tap(find.byKey(const Key("loginButton")));
    await tester.pumpAndSettle();

    // Verify Home Screen
    expect(find.text("Product 1"), findsOneWidget);

    // ---------------- ADD TO CART ----------------

    await tester.tap(find.byKey(const Key("addCartButton")));
    await tester.pumpAndSettle();

    // Go to cart
    await tester.tap(find.byKey(const Key("goCart")));
    await tester.pumpAndSettle();

    // Verify item count
    expect(find.byKey(const Key("cartItems")), findsOneWidget);

    // ---------------- CHECKOUT FLOW ----------------

    await tester.tap(find.byKey(const Key("checkoutButton")));
    await tester.pumpAndSettle();

    // Verify success message
    expect(find.byKey(const Key("successText")), findsOneWidget);
  });
}
