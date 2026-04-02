import 'package:fpdart/fpdart.dart';
import 'exceptions.dart';

abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});
}

class CacheFailure extends Failure {
  const CacheFailure(String message, {String? code})
      : super(message, code: code);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(String message, {String? code})
      : super(message, code: code);
}

class ValidationFailure extends Failure {
  const ValidationFailure(String message, {String? code})
      : super(message, code: code);
}

class UnknownFailure extends Failure {
  const UnknownFailure(String message, {String? code})
      : super(message, code: code);
}

extension ExceptionToFailure on AppException {
  Failure toFailure() {
    switch (runtimeType) {
      case CacheException:
        return CacheFailure(message, code: code);
      case NotFoundException:
        return NotFoundFailure(message, code: code);
      case ValidationException:
        return ValidationFailure(message, code: code);
      default:
        return UnknownFailure(message, code: code);
    }
  }
}

typedef Result<T> = Either<Failure, T>;
