import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starter_kit_supabase_version/src/core/notification/in_app_notification.dart';
import 'package:starter_kit_supabase_version/src/core/utils/loading_utils/loading_provider.dart';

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
      if (next == null) return;

      final loadingState = ref.read(globalLoadingProvider);

      if (loadingState > 0) {
        EasyLoading.dismiss();
      }

      final navigatorContext = navigatorKey.currentContext!;
      InAppNotification.show(format: next, context: navigatorContext);

      ref.read(inAppNotificationProvider.notifier).clear();
    });

    return child;
  }
}
