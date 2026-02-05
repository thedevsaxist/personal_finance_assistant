import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:starter_kit_supabase_version/src/app/router/auto_router_router.gr.dart';
import 'package:starter_kit_supabase_version/src/app/theme/app_colors.dart';
import 'package:starter_kit_supabase_version/src/app/theme/font_weights.dart';
import 'package:starter_kit_supabase_version/src/app/theme/text_styles.dart';
import 'package:starter_kit_supabase_version/src/core/logger/logger_service.dart';
import 'package:starter_kit_supabase_version/src/shared/utils/email_validator.dart';
import 'package:starter_kit_supabase_version/src/shared/utils/password_validator.dart';
import 'package:starter_kit_supabase_version/src/shared/widgets/app_text_field.dart';
import 'package:starter_kit_supabase_version/src/shared/widgets/primary_button.dart';
import 'package:starter_kit_supabase_version/src/features/auth/presentation/notifiers/login_notifier.dart';
import 'package:starter_kit_supabase_version/src/shared/widgets/socials_auth_button.dart';
import 'package:uicons/uicons.dart';

@RoutePage()
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  late TapGestureRecognizer _goToSignUpScreenRecognizer;

  @override
  void initState() {
    super.initState();
    _goToSignUpScreenRecognizer = TapGestureRecognizer()..onTap = _goToSignUpScreen;
  }

  @override
  void dispose() {
    _goToSignUpScreenRecognizer.dispose();
    super.dispose();
  }

  void _goToSignUpScreen() {
    context.router.replace(const SignUpRoute());
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Text("Login", style: AppTextStyle.displayLarge.copyWith(fontWeight: AppFontWeight.semiBold)),

              SizedBox(height: 32.h),

              Form(
                key: formKey,
                child: Column(
                  spacing: 16.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextField(
                      hintText: "Email",
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) => emailValidator(value),
                      onChanged: (currentEmail) => ref.read(loginScreenProvider.notifier).updateEmail(currentEmail),
                    ),
                    AppTextField(
                      hintText: "Password",
                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      validator: (value) => passwordValidator(value),
                      obscureText: ref.read(loginScreenProvider).isPasswordVisible,
                      toggleVisibility: () => ref.read(loginScreenProvider.notifier).toggleVisibility(),
                      onChanged: (currentPassword) =>
                          ref.read(loginScreenProvider.notifier).updatePassword(currentPassword),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 32.h),

              PrimaryButton(
                label: "Login",
                fill: true,
                onTap:
                    (ref.watch(loginScreenProvider).email.isNotEmpty &&
                        ref.watch(loginScreenProvider).password.isNotEmpty)
                    ? () {
                        if (formKey.currentState!.validate()) {
                          ref.read(loginScreenProvider.notifier).login();
                        }
                      }
                    : null,
              ),

              SizedBox(height: 32.h),

              Row(
                spacing: 8.w,
                children: [
                  Expanded(child: Divider(color: AppColors.surfaceDividers)),

                  Text(
                    "OR",
                    textAlign: TextAlign.center,
                    style: AppTextStyle.labelLarge.copyWith(
                      fontWeight: AppFontWeight.semiBold,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  Expanded(child: Divider(color: AppColors.surfaceDividers)),
                ],
              ),

              SizedBox(height: 32.h),

              SocialsAuthButton(
                prefix: Brand(Brands.google, size: 24.sp),
                label: "Google",
                onTap: () {
                  ref.read(loggerServiceProvider).i(ref.watch(loginScreenProvider).email);
                  ref.read(loggerServiceProvider).i(ref.watch(loginScreenProvider).password);
                },
              ),

              SizedBox(height: 8.h),

              SocialsAuthButton(
                prefix: Icon(UIcons.brands.apple, color: AppColors.white, size: 24.sp),
                label: "Apple",
                onTap: () {},
              ),

              const Spacer(),

              RichText(
                text: TextSpan(
                  text: "Don't have an account? ",
                  style: AppTextStyle.bodyLarge.copyWith(color: AppColors.textPrimary, letterSpacing: 0),
                  children: [
                    TextSpan(
                      text: "Sign up",
                      recognizer: _goToSignUpScreenRecognizer,
                      style: AppTextStyle.bodyLarge.copyWith(
                        color: AppColors.primary,
                        fontWeight: AppFontWeight.semiBold,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }
}
