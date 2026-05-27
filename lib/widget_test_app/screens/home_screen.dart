import 'package:flutter/material.dart';
import 'package:testing_quality_assurance/widget_test_app/screens/second_screen.dart';
import 'package:testing_quality_assurance/widget_test_app/widgets/custom_button.dart';
import 'package:testing_quality_assurance/widget_test_app/widgets/custom_form.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String message = "Hello";

  void changeMessage() {
    setState(() {
      message = "Button Clicked";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Widget Tests App")),
      body: Column(
        children: [
          Text(message, key: const Key("messageText")),

          CustomButton(text: "Click Me", onPressed: changeMessage),

          CustomForm(),

          ElevatedButton(
            key: const Key("navButton"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SecondScreen()),
              );
            },
            child: const Text("Go Next"),
          ),
        ],
      ),
    );
  }
}
