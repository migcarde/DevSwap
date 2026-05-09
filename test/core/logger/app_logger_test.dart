import 'package:flutter_test/flutter_test.dart';
import 'package:dev_swap/core/logger/app_logger.dart';

void main() {
  group('AppLogger', () {
    test('should not throw when logging debug messages', () {
      expect(() => AppLogger.d('Test debug message'), returnsNormally);
    });

    test('should not throw when logging info messages', () {
      expect(() => AppLogger.i('Test info message'), returnsNormally);
    });

    test('should not throw when logging warning messages', () {
      expect(() => AppLogger.w('Test warning message'), returnsNormally);
    });

    test('should not throw when logging error messages', () {
      expect(() => AppLogger.e('Test error message'), returnsNormally);
    });

    test('should handle errors and stack traces', () {
      final error = Exception('Test error');
      final stackTrace = StackTrace.current;
      expect(
        () => AppLogger.e('Error with stack trace', error, stackTrace),
        returnsNormally,
      );
    });
  });
}
