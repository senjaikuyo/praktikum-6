import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioClient {
  DioClient({String appVersion = '1.0.0'}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://fakestoreapi.com',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['X-App-Version'] = appVersion;
          options.extra['requestStartTime'] = DateTime.now();
          debugPrint('➡️ [HTTP ${options.method}] ${options.uri}');
          debugPrint('   Headers: X-App-Version=$appVersion');
          handler.next(options);
        },
        onResponse: (response, handler) {
          final elapsedMs = _calculateElapsedMs(response.requestOptions);
          debugPrint(
            '✅ [STATUS ${response.statusCode}] '
            '${response.requestOptions.path} (${elapsedMs}ms)',
          );
          handler.next(response);
        },
        onError: (DioException err, handler) {
          final elapsedMs = _calculateElapsedMs(err.requestOptions);
          debugPrint(
            '❌ [DIO ERROR ${err.response?.statusCode ?? err.type.name}] '
            '${err.requestOptions.path} (${elapsedMs}ms)',
          );
          handler.next(err);
        },
      ),
    );
  }

  late final Dio _dio;

  Dio get client => _dio;

  int _calculateElapsedMs(RequestOptions options) {
    final start = options.extra['requestStartTime'] as DateTime?;
    if (start == null) return 0;
    return DateTime.now().difference(start).inMilliseconds;
  }
}
