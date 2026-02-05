import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:personal_finance_assistant/src/app/app.dart';

/// Primary button widget for the Outbound travel app.
///
/// This file contains the [PrimaryButton] widget which provides a consistent
/// primary button design across the application with customizable prefix/suffix
/// icons and flexible sizing options.

/// A customizable primary button widget with consistent styling.
///
/// The [PrimaryButton] provides a standardized button design with:
/// - Primary color background with rounded corners
/// - Optional prefix and suffix widgets (typically icons)
/// - Flexible sizing (fill width or wrap content)
///
/// Example usage:
/// ```dart
/// PrimaryButton(
///   label: 'Book Trip',
///   onTap: () => _handleBooking(),
///   prefix: Icon(Icons.flight),
///   fill: true,
/// )
/// ```
class PrimaryButton extends StatelessWidget {
  /// Whether the button should fill the available width.
  ///
  /// When [true], the button expands to fill its container width.
  /// When [false], the button wraps its content. Defaults to [false].
  final bool fill;

  /// The text label displayed on the button.
  final String label;

  /// Optional widget displayed before the label (typically an icon).
  final Widget? prefix;

  /// Optional widget displayed after the label (typically an icon).
  final Widget? suffix;

  /// Callback function executed when the button is tapped.
  final void Function()? onTap;

  final EdgeInsetsGeometry? padding;

  final double? fontSize;

  final Color? backgroundColor;

  /// Creates a [PrimaryButton] widget.
  ///
  /// The [label] and [onTap] parameters are required.
  /// The [prefix], [suffix] are optional decorative widgets.
  /// The [fill] parameter defaults to [false].
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.prefix,
    this.suffix,
    this.fill = false,
    this.padding,
    this.fontSize,
    this.backgroundColor,
    this.isLoading = false,
  });

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 1,
        backgroundColor: backgroundColor ?? AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadiusStyles.borderRadius12,
          side: BorderSide(color: AppColors.alphaBlack05),
        ),
        padding: padding ?? EdgeInsets.symmetric(vertical: 10.sp, horizontal: 16.sp),
      ),
      onPressed: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        spacing: 8.w,
        children: isLoading
            ? [
                SizedBox(
                  height: 20.h,
                  width: 20.h,
                  child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                ),
              ]
            : [
                if (prefix != null) prefix!,
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.bodyLarge.copyWith(
                    color: AppColors.white,
                    fontSize: 18.sp,
                    fontWeight: AppFontWeight.bold,
                    letterSpacing: .1,
                  ),
                ),
                if (suffix != null) const Spacer(),
                if (suffix != null) suffix!,
              ],
      ),
    );
  }
}
