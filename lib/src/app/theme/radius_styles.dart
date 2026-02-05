// ignore_for_file: prefer-match-file-name, public_member_api_docs
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppRadiusStyles {
  static final borderRadius4 = BorderRadius.circular(4.r);
  static final full = BorderRadius.circular(99.r);
  static final borderRadius8 = BorderRadius.circular(8.r);
  static final borderRadius12 = BorderRadius.circular(12.r);
  static final borderRadius14 = BorderRadius.circular(14.r);
  static final borderRadius16 = BorderRadius.circular(16.r);
  static final borderRadius18 = BorderRadius.circular(18.r);
  static final borderRadiusTB14 = BorderRadius.only(
    topLeft: Radius.circular(14.r),
    bottomLeft: Radius.circular(14.r),
  );
  static final borderRadius24 = BorderRadius.circular(24.r);
  static final borderRadiusLR8 = BorderRadius.only(
    topLeft: Radius.circular(8.r),
    topRight: Radius.circular(8.r),
  );
  static final bottomSheetRadius = BorderRadius.only(
    topLeft: Radius.circular(16.r),
    topRight: Radius.circular(16.r),
  );
}
