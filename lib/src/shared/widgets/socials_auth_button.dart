import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';

/// Primary button widget for the Outbound travel app.
///
/// This file contains the [SocialsAuthButton] widget which provides a consistent
/// primary button design across the application with customizable prefix/suffix
/// icons and flexible sizing options.

/// A customizable primary button widget with consistent styling.
///
/// The [SocialsAuthButton] provides a standardized button design with:
/// - Primary color background with rounded corners
/// - Optional prefix and suffix widgets (typically icons)
/// - Flexible sizing (fill width or wrap content)
///
/// Example usage:
/// ```dart
/// SocialsAuthButton(
///   label: 'Book Trip',
///   onTap: () => _handleBooking(),
///   prefix: Icon(Icons.flight),
///   fill: true,
/// )
/// ```
class SocialsAuthButton extends StatelessWidget {
  /// The text label displayed on the button.
  final String label;

  /// Optional widget displayed before the label (typically an icon).
  final Widget? prefix;

  /// Optional widget displayed after the label (typically an icon).
  final Widget? suffix;

  /// Callback function executed when the button is tapped.
  final void Function() onTap;

  /// Creates a [SocialsAuthButton] widget.
  ///
  /// The [label] and [onTap] parameters are required.
  /// The [prefix], [suffix] are optional decorative widgets.
  /// The [fill] parameter defaults to [false].
  const SocialsAuthButton({super.key, required this.label, required this.onTap, this.prefix, this.suffix});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.inverseSurface,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadiusStyles.borderRadius12,
          side: BorderSide(color: AppColors.alphaBlack05),
        ),
        padding: EdgeInsets.symmetric(vertical: 10.sp, horizontal: 16.sp),
      ),
      onPressed: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        spacing: 8.w,
        children: [
          ?prefix,

          Text(
            label,
            textAlign: TextAlign.start,
            style: AppTextStyle.bodyLarge.copyWith(
              color: AppColors.white,
              fontSize: 18.sp,
              fontWeight: AppFontWeight.bold,
              letterSpacing: .1,
            ),
          ),
        ],
      ),
    );
  }
}
