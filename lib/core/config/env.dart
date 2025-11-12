import 'dart:io';

/// Enum untuk menandai environment yang aktif
enum AppEnvironment { dev, staging, prod }

/// Kelas konfigurasi global environment
class Env {
  static late AppEnvironment _env;
  static late String _baseUrl;
  static bool _isInitialized = false;

  /// Inisialisasi environment (panggil di main.dart sebelum runApp)
  static void init({
    AppEnvironment env = AppEnvironment.dev,
  }) {
    _env = env;

    switch (env) {
      case AppEnvironment.dev:
        _baseUrl = 'http://11.11.10.164/cafe_cintanya_disini/api/public'; // XAMPP
        break;
      case AppEnvironment.staging:
        _baseUrl = 'https://staging.cafecintanya.com/api';
        break;
      case AppEnvironment.prod:
        _baseUrl = 'https://cafecintanya.com/api';
        break;
    }

    _isInitialized = true;
  }

  /// Getter untuk Base URL
  static String get baseUrl {
    if (!_isInitialized) {
      throw Exception('Env belum diinisialisasi. Jalankan Env.init() di main.dart');
    }
    return _baseUrl;
  }

  /// Getter untuk flavor aktif
  static AppEnvironment get environment => _env;

  /// Cek apakah sedang di mode development (bisa dipakai untuk debug log)
  static bool get isDev => _env == AppEnvironment.dev;
}
