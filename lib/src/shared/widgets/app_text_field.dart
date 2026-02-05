import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    this.keyboardType,
    this.validator,
    required this.hintText,
    required this.onChanged,
    this.obscureText,
    this.toggleVisibility,
  });

  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final String hintText;
  final void Function(String) onChanged;
  final void Function()? toggleVisibility;
  final bool? obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      obscureText: obscureText ?? false,

      onChanged: onChanged,
      errorBuilder: (context, errorText) {
        return Row(
          spacing: 4.w,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.info_rounded, color: AppColors.errorMain, size: 18.sp),
            Text(
              errorText,
              style: AppTextStyle.bodyMedium.copyWith(color: AppColors.errorMain, fontWeight: AppFontWeight.medium),
            ),
          ],
        );
      },
      style: AppTextStyle.bodyLarge.copyWith(fontWeight: AppFontWeight.medium),
      decoration: InputDecoration(
        suffixIcon: obscureText != null
            ? GestureDetector(
                onTap: toggleVisibility,
                child: obscureText ?? false
                    ? Icon(Icons.visibility_off, color: AppColors.iconsTer, size: 20)
                    : Icon(Icons.visibility, color: AppColors.iconsTer, size: 20),
              )
            : null,
        hintText: hintText,
        hintStyle: AppTextStyle.bodyLarge.copyWith(color: Colors.grey.shade600, fontWeight: AppFontWeight.medium),

        errorBorder: OutlineInputBorder(
          borderRadius: AppRadiusStyles.borderRadius12,
          borderSide: BorderSide(color: AppColors.errorMain),
        ),

        border: OutlineInputBorder(
          borderRadius: AppRadiusStyles.borderRadius12,
          borderSide: BorderSide(color: AppColors.primary),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadiusStyles.borderRadius12,
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }
}
