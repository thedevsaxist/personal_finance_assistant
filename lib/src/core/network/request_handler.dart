import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starter_kit_supabase_version/src/core/core.dart';
import 'package:starter_kit_supabase_version/src/core/error/exception_mapper.dart';
import 'package:starter_kit_supabase_version/src/core/utils/loading_utils/loading_provider.dart';

/// A mixin to handle API requests with loading state and error mapping.
///
/// Classes using this mixin must expose a [Ref] property.
mixin RequestHandler {
  Ref get ref;

  /// Executes a request with automatic loading state management and error handling.
  ///
  /// [request]: A function that returns a Future of [ApiResults].
  /// [isLoading]: Whether to show the global loading indicator. Defaults to true.
  Future<ApiResults<T>> handleRequest<T>(Future<ApiResults<T>> Function() request, {bool isLoading = true}) async {
    if (isLoading) {
      ref.read(globalLoadingProvider.notifier).start();
    }

    try {
      return await request();
    } catch (e, st) {
      ref.read(loggerServiceProvider).e("Request failed", e, st);
      return ApiResults.failure(mapException(e));
    } finally {
      if (isLoading) {
        ref.read(globalLoadingProvider.notifier).stop();
      }
    }
  }
}
