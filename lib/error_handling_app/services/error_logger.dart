import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class ErrorLogger {
  static Future<void> logError(dynamic error, StackTrace stack) async {
    await FirebaseCrashlytics.instance.recordError(error, stack);
  }

  static Future<void> logMessage(String message) async {
    await FirebaseCrashlytics.instance.log(message);
  }
}
