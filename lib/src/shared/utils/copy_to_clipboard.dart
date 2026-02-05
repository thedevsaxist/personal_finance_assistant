import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void copyToClipboard(BuildContext context, String value){
  if (value.isNotEmpty) {
    Clipboard.setData(ClipboardData(text: value));
    // showToastNotification(
    //   message: "Referral code copied to clipboard",
    //   context: context,
    //   type: ToastNotificationType.success,
    // );
  } else {
    // showToastNotification(
    //   message: "Couldn't copy referral code",
    //   context: context,
    //   type: ToastNotificationType.error
    //   ,
    // );
  }
}