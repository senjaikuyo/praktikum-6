import 'package:dio/dio.dart';

abstract final class NetworkExceptionHandler {
  static bool isConnectionIssue(Object error) {
    return error is DioException &&
        (error.type == DioExceptionType.connectionError ||
            error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.sendTimeout ||
            error.type == DioExceptionType.receiveTimeout);
  }

  static String parseError(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'Koneksi habis waktu (Timeout). Periksa kecepatan internet Anda.';
        case DioExceptionType.connectionError:
          return 'Tidak ada koneksi internet. Pastikan Wi-Fi atau data seluler aktif.';
        case DioExceptionType.badResponse:
          final code = error.response?.statusCode;
          return switch (code) {
            400 => 'Permintaan tidak valid (HTTP 400 Bad Request).',
            401 => 'Sesi tidak sah atau kedaluwarsa (HTTP 401).',
            404 => 'Data atau endpoint tidak ditemukan di server (HTTP 404).',
            500 ||
            502 ||
            503 => 'Terjadi gangguan pada server pusat (HTTP $code).',
            _ => 'Server mengembalikan galat dengan kode status: $code.',
          };
        default:
          return 'Terjadi kesalahan jaringan yang tidak terduga.';
      }
    }
    return 'Kesalahan sistem internal: $error';
  }
}
