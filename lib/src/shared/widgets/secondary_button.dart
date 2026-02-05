import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';

class SecondaryButton extends StatelessWidget {
  final bool fill;
  final String label;
  final Color? labelColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final void Function()? onTap;
  final bool? isInverse;
  final String? subtitle;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;

  /// Optional widget displayed after the label (typically an icon).
  final Widget? suffix;

  /// Optional widget displayed before the label (typically an icon).
  final Widget? prefix;

  const SecondaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.padding,
    this.subtitle,
    this.isInverse,
    this.labelColor,
    this.backgroundColor,
    this.borderColor,
    this.fontSize,
    this.fill = false,
    this.prefix,
    this.borderRadius,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0.2,
        backgroundColor: backgroundColor ?? AppColors.surfaceBase,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? AppRadiusStyles.full,
          side: BorderSide(
            color: isInverse == true ? AppColors.alphaWhite20 : borderColor ?? AppColors.alphaBlack10,
            width: 1.w,
          ),
        ),
        padding: padding ?? EdgeInsets.symmetric(vertical: 8.sp, horizontal: 16.sp),
      ),
      onPressed: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        spacing: 8.w,
        children: [
          ?prefix,

          subtitle != null
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isInverse == true ? AppColors.white : labelColor ?? AppColors.primary,
                        fontWeight: AppFontWeight.semiBold,
                        letterSpacing: .1,
                      ),
                    ),

                    Text(
                      "$subtitle",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: AppFontWeight.medium,
                        letterSpacing: .1,
                      ),
                    ),
                  ],
                )
              : Text(
                  label,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: isInverse == true ? AppColors.white : labelColor ?? AppColors.primary,
                    fontWeight: AppFontWeight.bold,
                    letterSpacing: .1,
                    fontSize: fontSize,
                  ),
                ),

          ?suffix != null ? const Spacer() : null,

          ?suffix,
        ],
      ),
    );
  }
}
