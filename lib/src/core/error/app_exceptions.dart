// class AppException implements Exception {
//   final String message;
//   final String? code;
//   final StackTrace? stackTrace;

//   AppException(this.message, {this.code, this.stackTrace});

//   @override
//   String toString() => "AppException(code: $code, message: $message)";
// }

// class NetworkException extends AppException {
//   NetworkException(super.message, {super.code, super.stackTrace});
// }

// class CacheException extends AppException {
//   CacheException(super.message, {super.code, super.stackTrace});
// }

// class UnauthorizedException extends AppException {
//   UnauthorizedException(super.message) : super(code: 'unauthorized');
// }

// class TimeoutException extends AppException {
//   TimeoutException(super.message);
// }

// class ForbiddenException extends AppException {
//   ForbiddenException(super.message, {super.code, super.stackTrace});
// }

// class NotFoundException extends AppException {
//   NotFoundException(super.message, {super.code, super.stackTrace});
// }

// class BadRequestException extends AppException {
//   BadRequestException(super.message, {super.code, super.stackTrace});
// }

// class ServerErrorException extends AppException {
//   ServerErrorException(super.message, {super.code, super.stackTrace});
// }

// class UnknownHttpException extends AppException {
//   UnknownHttpException(super.message, {super.code, super.stackTrace});
// }
