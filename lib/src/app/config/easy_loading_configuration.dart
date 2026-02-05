import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';

void configureEasyLoading({required bool isDarkMode}) {
  EasyLoading.instance
    ..indicatorSize = 28
    ..indicatorType = EasyLoadingIndicatorType.ring
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorColor = AppColors.primary
    ..progressColor = AppColors.primary
    ..backgroundColor = isDarkMode ? AppColors.backgroundDark : AppColors.backgroundLight
    ..boxShadow = <BoxShadow>[]
    ..textColor = AppColors.textPrimaryLight
    ..maskColor = Colors.blue.withValues(alpha: 0.5)
    ..maskType = EasyLoadingMaskType.black
    ..userInteractions = false
    ..dismissOnTap = false;
}
