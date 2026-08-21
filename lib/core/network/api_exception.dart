
import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({
    required this.message,
    this.statusCode,
  });

  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Request timed out. Please try again.',
        );

      case DioExceptionType.connectionError:
        return ApiException(
          message: 'No internet connection.',
        );

      case DioExceptionType.badResponse:
        return ApiException(
          message: _getResponseMessage(error),
          statusCode: error.response?.statusCode,
        );

      default:
        return ApiException(
          message: 'Something went wrong. Please try again.',
        );
    }
  }

  static String _getResponseMessage(DioException error) {
    final statusCode = error.response?.statusCode;

    switch (statusCode) {
      case 400:
        return 'Bad request.';
      case 401:
        return 'Unauthorized.';
      case 403:
        return 'Access denied.';
      case 404:
        return 'Resource not found.';
      case 500:
        return 'Server error.';
      default:
        return 'API request failed.';
    }
  }

  @override
  String toString() => message;
}
