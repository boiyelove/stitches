import 'package:flutter/foundation.dart';

enum LogLevel { debug, info, warning, error }

class Logger {
  static void debug(String message, [dynamic data]) {
    _log(LogLevel.debug, message, data);
  }

  static void info(String message, [dynamic data]) {
    _log(LogLevel.info, message, data);
  }

  static void warning(String message, [dynamic data]) {
    _log(LogLevel.warning, message, data);
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _log(LogLevel.error, message, error);
    if (stackTrace != null && kDebugMode) {
      debugPrint(stackTrace.toString());
    }
  }

  static void _log(LogLevel level, String message, [dynamic data]) {
    if (kDebugMode) {
      final timestamp = DateTime.now().toIso8601String();
      final levelStr = level.name.toUpperCase();
      debugPrint('[$timestamp] [$levelStr] $message');
      if (data != null) {
        debugPrint('Data: $data');
      }
    }
    
    // In production, send to logging service (Firebase Crashlytics, Sentry, etc.)
  }
}
