import 'package:starter_kit_supabase_version/src/core/network/api_results.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

NetworkException mapException(Object e) {
  if (e is AuthException) {
    // Auth errors: invalid login, user not found, etc.
    return NetworkException.badRequest(e.message);
  }

  if (e is PostgrestException) {
    // Database errors
    // e.code could be checked for specific PG error codes (e.g. 23505 for unique violation)
    return NetworkException.badResponse(e.message);
  }

  if (e is StorageException) {
    return NetworkException.unexpectedError(e.message);
  }

  if (e is FunctionException) {
    return NetworkException.unexpectedError(e.toString());
  }

  // Handle other known exceptions or fallback
  return NetworkException.unexpectedError(e.toString());
}
