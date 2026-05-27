import 'package:flutter/material.dart';

class CustomForm extends StatefulWidget {
  const CustomForm({super.key});

  @override
  State<CustomForm> createState() => _CustomFormState();
}

class _CustomFormState extends State<CustomForm> {
  final controller = TextEditingController();
  String error = "";

  void validate() {
    setState(() {
      if (controller.text.isEmpty) {
        error = "Field cannot be empty";
      } else {
        error = "";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(key: const Key("textField"), controller: controller),
        ElevatedButton(
          key: const Key("submitBtn"),
          onPressed: validate,
          child: const Text("Submit"),
        ),
        Text(error, key: const Key("errorText")),
      ],
    );
  }
}
