import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/app/theme/app_colors.dart';

part 'in_app_notification.g.dart';

enum ToastNotificationType { success, error }

@riverpod
class InAppNotificationNotifier extends Notifier<InAppNotificationFormat?> {
  @override
  InAppNotificationFormat? build() => null;

  void show(InAppNotificationFormat notification) {
    state = notification;
  }

  void clear() {
    state = null;
  }
}

class InAppNotificationFormat {
  String message;
  ToastNotificationType type;

  InAppNotificationFormat({required this.message, required this.type});
}

class InAppNotification {
  static void show({
    required InAppNotificationFormat format,
    // required String message,
    required BuildContext context,
    Duration? snackbarDuration,
    // required ToastNotificationType type,
  }) {
    debugPrint("Showing InAppNotification: ${format.message}");
    DelightToastBar(
      snackbarDuration: snackbarDuration ?? const Duration(milliseconds: 3000),
      autoDismiss: true,
      position: DelightSnackbarPosition.top,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
              boxShadow: const [BoxShadow(spreadRadius: 1, blurRadius: 4, offset: Offset(0, 2), color: Colors.black12)],
            ),
            child: Row(
              children: [
                format.type == ToastNotificationType.success
                    ? Icon(Icons.check_circle, color: AppColors.successMain)
                    : Icon(Icons.cancel, color: AppColors.errorMain),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    format.message,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(CupertinoIcons.xmark_circle, color: Colors.black),
              ],
            ),
          ),
        );
      },
    ).show(context);
  }
}
