import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// Centralized logging utility for the DevSwap application.
/// 
/// This class encapsulates the [Logger] package to provide consistent
/// logging across the app. It supports different levels: debug, info,
/// warning, and error.
/// 
/// In production, [Level.debug] and [Level.info] can be disabled
/// to keep logs clean and secure.
class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
    // Disable logging in release mode for non-critical levels
    filter: ProductionFilter(),
  );

  /// Log a message at the debug level.
  /// Used for information useful during development.
  static void d(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      _logger.d(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log a message at the info level.
  /// Used for general application flow information.
  static void i(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      _logger.i(message, error: error, stackTrace: stackTrace);
    }
  }

  /// Log a message at the warning level.
  /// Used for non-critical issues that should be addressed.
  static void w(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  /// Log a message at the error level.
  /// Used for critical failures and exceptions.
  static void e(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }
}

/// Custom filter to handle logging in different environments.
class ProductionFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    if (kReleaseMode) {
      // In release mode, only log warnings and errors
      return event.level.index >= Level.warning.index;
    }
    // In debug/profile mode, log everything
    return true;
  }
}
