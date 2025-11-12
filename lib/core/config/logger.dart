import 'package:logger/logger.dart';
import 'env.dart';

/// Utility class untuk logging yang terintegrasi dengan konfigurasi environment.
/// Digunakan agar log hanya tampil di mode development (bukan di production).
class AppLogger {
  // Inisialisasi instance Logger dari package `logger`
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2, // jumlah baris stack trace
      errorMethodCount: 5,
      lineLength: 90,
      colors: true,
      printEmojis: true,
      printTime: false,
    ),
  );

  /// Log level: INFO
  static void i(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (Env.isDev) {
      _logger.i(_composeMessage(message, error, stackTrace));
    }
  }

  /// Log level: WARNING
  static void w(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (Env.isDev) {
      _logger.w(_composeMessage(message, error, stackTrace));
    }
  }

  /// Log level: ERROR (selalu tampil, bahkan di production jika perlu)
  static void e(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(_composeMessage(message, error, stackTrace));
  }

  /// Log level: DEBUG
  static void d(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    if (Env.isDev) {
      _logger.d(_composeMessage(message, error, stackTrace));
    }
  }

  /// Helper untuk menggabungkan message + error + stackTrace jadi satu string
  static String _composeMessage(
    dynamic message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    final buffer = StringBuffer();

    buffer.writeln(message);

    if (error != null) {
      buffer.writeln('🔴 Error: $error');
    }
    if (stackTrace != null) {
      buffer.writeln('📄 StackTrace: $stackTrace');
    }

    return buffer.toString();
  }
}
