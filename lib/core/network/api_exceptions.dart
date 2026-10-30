
import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/api_error.dart';

class ApiExceptions {
  static ApiError handelError(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;
    String message = 'Something went wrong';
    if (data is Map<String, dynamic> && data['message'] != null) {
      return ApiError(
        message: data['message'] ?? message,
        statusCode: data['data']?['status'],
      );
    }

    switch (error.type) {
      case DioExceptionType.badCertificate:
        return ApiError(message: 'BadCertificate');
      case DioExceptionType.badResponse:
        return ApiError(message: 'BadResponse');
      case DioExceptionType.cancel:
        return ApiError(message: 'Cancel');
      case DioExceptionType.connectionError:
        return ApiError(message: 'ConnectionError');
      case DioExceptionType.connectionTimeout:
        return ApiError(message: 'connectionTimeout');
      case DioExceptionType.receiveTimeout:
        return ApiError(message: 'receiveTimeout');
      case DioExceptionType.sendTimeout:
        return ApiError(message: 'SendTimeout');
      case DioExceptionType.transformTimeout:
        return ApiError(message: 'TransformTimeout');
      case DioExceptionType.unknown:
        return ApiError(message: 'Unknown');
      default:
        return ApiError(
          message: 'The Was An Error We Are Working To Fix It ⭐ ',
        );
    }
  }
}
