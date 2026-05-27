import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Column(
        children: [
          TextField(
            key: const Key("loginEmail"),
            controller: emailController,
            decoration: const InputDecoration(hintText: "Email"),
          ),

          TextField(
            key: const Key("loginPassword"),
            controller: passwordController,
            decoration: const InputDecoration(hintText: "Password"),
          ),

          ElevatedButton(
            key: const Key("loginButton"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            },
            child: const Text("Login"),
          ),

          TextButton(
            key: const Key("signupNav"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SignupScreen()),
              );
            },
            child: const Text("Signup"),
          ),
        ],
      ),
    );
  }
}
