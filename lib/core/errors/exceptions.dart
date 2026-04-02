abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => '[$code] $message';
}

class CacheException extends AppException {
  const CacheException(String message, {String? code})
      : super(message, code: code ?? 'CACHE_ERROR');
}

class NotFoundException extends AppException {
  const NotFoundException(String message, {String? code})
      : super(message, code: code ?? 'NOT_FOUND');
}

class ValidationException extends AppException {
  const ValidationException(String message, {String? code})
      : super(message, code: code ?? 'VALIDATION_ERROR');
}

class NetworkException extends AppException {
  const NetworkException(String message, {String? code})
      : super(message, code: code ?? 'NETWORK_ERROR');
}
