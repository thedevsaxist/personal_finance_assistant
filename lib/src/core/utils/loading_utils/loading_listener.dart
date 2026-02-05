import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/src/core/core.dart';

class GlobalLoadingListener extends ConsumerWidget {
  final Widget child;
  final GlobalKey<NavigatorState> navigatorKey;

  const GlobalLoadingListener({required this.child, super.key, required this.navigatorKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<int>(globalLoadingProvider, (prev, next) {
      if (next > 0) {
        EasyLoading.show();
      } else {
        EasyLoading.dismiss();
      }
    });

    ref.listen<InAppNotificationFormat?>(inAppNotificationProvider, (prev, next) {
      debugPrint("GlobalLoadingListener: Notification received: ${next?.message}");
      if (next == null) return;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        final loadingState = ref.read(globalLoadingProvider);

        if (loadingState > 0) {
          EasyLoading.dismiss();
        }

        final navigatorContext = navigatorKey.currentContext;
        if (navigatorContext == null) {
          debugPrint("GlobalLoadingListener: navigatorContext is null!");
          return;
        }

        InAppNotification.show(
          format: InAppNotificationFormat(message: next.message, type: next.type),
          context: navigatorContext,
        );

        ref.read(inAppNotificationProvider.notifier).clear();
      });
    });

    return child;
  }
}
