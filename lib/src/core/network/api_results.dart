import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_results.freezed.dart';

@freezed
class ApiResults<T> with _$ApiResults<T> {
  const factory ApiResults.success(T data) = _Success<T>;
  const factory ApiResults.failure(NetworkException error) = _Failure<T>;
}

@freezed
class NetworkException with _$NetworkException {
  const NetworkException._();
  const factory NetworkException.requestCancelled() = RequestCancelled;
  const factory NetworkException.unauthorizedRequest(String? reason) = UnauthorizedRequest;
  const factory NetworkException.forbidden(String? reason) = Forbidden;
  const factory NetworkException.badRequest(String? reason) = BadRequest;
  const factory NetworkException.badResponse(String? reason) = BadResponse;
  const factory NetworkException.notFound(String? reason) = NotFound;
  const factory NetworkException.internalServerError(String? reason) = InternalServerError;
  const factory NetworkException.noInternetConnection() = NoInternetConnection;
  const factory NetworkException.timeout() = Timeout;
  const factory NetworkException.unexpectedError(String? reason) = UnexpectedError;

  String get message => when(
    requestCancelled: () => "Request was cancelled",
    unauthorizedRequest: (reason) => reason ?? "Unauthorized request",
    forbidden: (reason) => reason ?? "Access forbidden",
    badRequest: (reason) => reason ?? "Bad request",
    badResponse: (reason) => reason ?? "Bad response from server",
    notFound: (reason) => reason ?? "Resource not found",
    internalServerError: (reason) => reason ?? "Internal server error",
    noInternetConnection: () => "No internet connection",
    timeout: () => "Request timeout",
    unexpectedError: (reason) => reason ?? "An unexpected error occurred",
  );
}
