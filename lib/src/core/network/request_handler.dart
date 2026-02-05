import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/src/core/core.dart';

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
      ref.read(loggerServiceProvider).e("RequestHandler: Request failed", e, st);
      final error = mapException(e);
      // ref.read(loggerServiceProvider).w("RequestHandler: showing notification for error: ${error.message}");

      ref
          .read(inAppNotificationProvider.notifier)
          .show(InAppNotificationFormat(message: error.message, type: ToastNotificationType.error));

      return ApiResults.failure(error);
    } finally {
      if (isLoading) {
        ref.read(globalLoadingProvider.notifier).stop();
      }
    }
  }
}
