import 'package:dio/dio.dart';
import 'package:cafe_cintanya_disini/core/config/env.dart';
import 'package:cafe_cintanya_disini/core/config/logger.dart';

class ApiClient {
  final Dio _dio;

  ApiClient(this._dio) {
    _dio.options = BaseOptions(
      baseUrl: Env.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    );

    _dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Tambahkan JWT token jika ada
          final token = await _getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          AppLogger.d('➡️ [${options.method}] ${options.uri}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.i('✅ Response ${response.statusCode} - ${response.data}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          AppLogger.e('❌ Error: ${e.response?.statusCode} - ${e.message}');
          return handler.next(e);
        },
      ),
    ]);
  }

  // Contoh get token (nanti ambil dari SharedPreferences/Hive)
  Future<String?> _getToken() async {
    // TODO: Ganti dengan AuthLocalSource
    return null;
  }

  // Request helper
  Future<Response> get(String path, {Map<String, dynamic>? query}) async {
    return await _dio.get(path, queryParameters: query);
  }

  Future<Response> post(String path, {dynamic data}) async {
    return await _dio.post(path, data: data);
  }

  Future<Response> put(String path, {dynamic data}) async {
    return await _dio.put(path, data: data);
  }

  Future<Response> delete(String path, {dynamic data}) async {
    return await _dio.delete(path, data: data);
  }
}
