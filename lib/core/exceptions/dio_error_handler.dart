import 'package:dio/dio.dart';
import 'package:my_app/core/exceptions/api_exceptions.dart';

/// Converts a [DioException] into a typed [ApiException].
///
/// Usage in repository:
/// ```dart
/// try {
///   return await _api.getSomething();
/// } on DioException catch (e) {
///   throw handleDioError(e);
/// }
/// ```
ApiException handleDioError(DioException e) {
  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.receiveTimeout ||
      e.type == DioExceptionType.sendTimeout) {
    return const TimeoutException();
  }

  if (e.type == DioExceptionType.connectionError) {
    return const NoInternetException();
  }

  if (e.type == DioExceptionType.badResponse) {
    final statusCode = e.response?.statusCode;
    final data = e.response?.data;

    if (data != null) {
      String message;

      if (data case {'message': final String msg}) {
        message = msg;
      } else if (data case {'error': final String err}) {
        message = err;
      } else if (data is String) {
        message = data;
      } else {
        message = data.toString();
      }

      return ApiException('[$statusCode] $message', code: statusCode);
    }

    if (statusCode == 403) {
      return const ApiException(
        'Access denied. You do not have permission to perform this action.',
        code: 403,
      );
    } else if (statusCode == 404) {
      return const ApiException('Resource not found.', code: 404);
    } else if (statusCode == 500) {
      return const ApiException(
        'Server error. Please try again later.',
        code: 500,
      );
    }
  }

  return const ApiException('Unexpected error occurred');
}
