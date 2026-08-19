import 'package:logger/logger.dart';

/// Central logger. Never log passwords, OTPs, tokens, medical records.
class AppLogger {
  AppLogger._();
  static final Logger _logger = Logger(
    printer: PrettyPrinter(methodCount: 2, errorMethodCount: 8),
  );
  static void debug(String message, [Object? error]) =>
      _logger.d(message, error: error);
  static void info(String message, [Object? error]) =>
      _logger.i(message, error: error);
  static void warning(String message, [Object? error]) =>
      _logger.w(message, error: error);
  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) =>
      _logger.e(message, error: error, stackTrace: stackTrace);
}
