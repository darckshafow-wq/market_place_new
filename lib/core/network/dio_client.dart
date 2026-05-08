import 'package:dio/dio.dart';
import 'package:market_piece_new/core/constants/api_constants.dart';
import 'package:market_piece_new/core/network/api_interceptor.dart';

/// Client HTTP centralisé avec Dio
class DioClient {
  static DioClient? _instance;
  late final Dio dio;

  DioClient._() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
        receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Intercepteurs
    dio.interceptors.addAll([
      ApiInterceptor(),
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    ]);
  }

  /// Singleton
  static DioClient get instance {
    _instance ??= DioClient._();
    return _instance!;
  }

  // ── Méthodes HTTP ──

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return dio.get(path, queryParameters: queryParameters, options: options);
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Options? options,
  }) async {
    return dio.post(path, data: data, options: options);
  }

  Future<Response> put(
    String path, {
    dynamic data,
    Options? options,
  }) async {
    return dio.put(path, data: data, options: options);
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    Options? options,
  }) async {
    return dio.delete(path, data: data, options: options);
  }

  Future<Response> patch(
    String path, {
    dynamic data,
    Options? options,
  }) async {
    return dio.patch(path, data: data, options: options);
  }
}
