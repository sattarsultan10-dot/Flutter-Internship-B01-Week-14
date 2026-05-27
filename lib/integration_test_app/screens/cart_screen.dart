import 'package:flutter/material.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  final int count;

  const CartScreen({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),

      body: Column(
        children: [
          Text("Items: $count", key: const Key("cartItems")),

          ElevatedButton(
            key: const Key("checkoutButton"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CheckoutScreen()),
              );
            },
            child: const Text("Checkout"),
          ),
        ],
      ),
    );
  }
}
