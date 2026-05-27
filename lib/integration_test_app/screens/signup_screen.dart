import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Column(
        children: [
          TextField(
            key: const Key("signupName"),
            controller: nameController,
            decoration: const InputDecoration(hintText: "Name"),
          ),

          ElevatedButton(
            key: const Key("signupButton"),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Signup Successful")),
              );
            },
            child: const Text("Create Account"),
          ),
        ],
      ),
    );
  }
}
