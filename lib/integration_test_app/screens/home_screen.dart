import 'package:flutter/material.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int cartCount = 0;

  void addToCart() {
    setState(() {
      cartCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart: $cartCount")),
      body: Column(
        children: [
          const Text("Product 1"),

          ElevatedButton(
            key: const Key("addCartButton"),
            onPressed: addToCart,
            child: const Text("Add To Cart"),
          ),

          ElevatedButton(
            key: const Key("goCart"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartScreen(count: cartCount)),
              );
            },
            child: const Text("Go To Cart"),
          ),
        ],
      ),
    );
  }
}
