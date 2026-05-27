import 'package:flutter/material.dart';
import 'package:testing_quality_assurance/error_handling_app/services/error_logger.dart';
import 'package:testing_quality_assurance/error_handling_app/widgets/custom_error_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool hasError = false;
  String errorMessage = "";

  Future<void> fetchData() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      // Fake error
      throw Exception("Internet connection failed");
    } catch (e, stack) {
      // Log error
      await ErrorLogger.logError(e, stack);

      setState(() {
        hasError = true;
        errorMessage = "No internet connection. Please try again.";
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Error Handling App")),

      body: hasError
          ? CustomErrorWidget(
              message: errorMessage,
              onRetry: () {
                setState(() {
                  hasError = false;
                });

                fetchData();
              },
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
