import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle {
  static final _isIOS = Platform.isIOS;
  static final _fallbackFontFamily = GoogleFonts.nunito().fontFamily;
  static final String? fontFamily = _isIOS ? 'SFProRounded' : _fallbackFontFamily;

  static final TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w900, // Black
    fontSize: 57.sp,
    height: 1.12,
    letterSpacing: -0.25,
  );

  static final TextStyle displayMedium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w900, // Black
    fontSize: 45.sp,
    height: 1.15,
  );

  static final TextStyle displaySmall = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w900, // Black
    fontSize: 36.sp,
    height: 1.22,
  );

  static final TextStyle headlineLarge = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600, // Bold
    fontSize: 32.sp,
    height: 1.25,
  );

  static final TextStyle headlineMedium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600, // Bold
    fontSize: 28.sp,
    height: 1.28,
  );

  static final TextStyle headlineSmall = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600, // Bold
    fontSize: 24.sp,
    height: 1.33,
  );

  static final TextStyle titleLarge = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500, // Medium
    fontSize: 22.sp,
    height: 1.27,
  );

  static final TextStyle titleMedium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500, // Medium
    fontSize: 16.sp,
    height: 1.5,
    letterSpacing: 0.15,
  );

  static final TextStyle titleSmall = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500, // Medium
    fontSize: 14.sp,
    height: 1.43,
    letterSpacing: 0.1,
  );

  static final TextStyle labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500, // Medium
    fontSize: 14.sp,
    height: 1.43,
    letterSpacing: 0.1,
  );

  static final TextStyle labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500, // Medium
    fontSize: 12.sp,
    height: 1.33,
    letterSpacing: 0.5,
  );

  static final TextStyle labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500, // Medium
    fontSize: 11.sp,
    height: 1.45,
    letterSpacing: 0.5,
  );

  static final TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400, // Regular
    fontSize: 16.sp,
    height: 1.5,
    letterSpacing: 0,
  );

  static final TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400, // Regular
    fontSize: 14.sp,
    height: 1.43,
    letterSpacing: 0,
  );

  static final TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400, // Regular
    fontSize: 12.sp,
    height: 1.33,
    letterSpacing: 0,
  );
}
