/// Base API exception for all network-related errors.
class ApiException implements Exception {
  const ApiException(this.message, {this.code});

  final String message;
  final int? code;

  @override
  String toString() => 'ApiException: $message (Code: $code)';
}

/// Thrown when a request times out.
class TimeoutException extends ApiException {
  const TimeoutException() : super('Request timed out. Please try again.');
}

/// Thrown when there is no internet connection.
class NoInternetException extends ApiException {
  const NoInternetException() : super('No internet connection.');
}

/// Thrown for 4xx client errors.
class BadRequestException extends ApiException {
  const BadRequestException(super.message, {super.code});
}

/// Thrown for 5xx server errors.
class ServerErrorException extends ApiException {
  const ServerErrorException(super.message, {super.code});
}
