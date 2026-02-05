import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:personal_finance_assistant/src/app/router/auto_router_router.gr.dart';
import 'package:personal_finance_assistant/src/app/theme/app_colors.dart';
import 'package:personal_finance_assistant/src/app/theme/font_weights.dart';
import 'package:personal_finance_assistant/src/app/theme/text_styles.dart';
import 'package:personal_finance_assistant/src/features/auth/presentation/notifiers/sign_up_notifier.dart';
import 'package:personal_finance_assistant/src/shared/utils/email_validator.dart';
import 'package:personal_finance_assistant/src/shared/widgets/app_text_field.dart';
import 'package:personal_finance_assistant/src/shared/widgets/primary_button.dart';
import 'package:personal_finance_assistant/src/shared/widgets/socials_auth_button.dart';
import 'package:uicons/uicons.dart';

@RoutePage()
class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscurePassword = true;
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phonNumberController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  late TapGestureRecognizer _goToLoginScreenRecognizer;

  @override
  void initState() {
    super.initState();
    _goToLoginScreenRecognizer = TapGestureRecognizer()..onTap = _goToLoginScreen;
  }

  @override
  void dispose() {
    _goToLoginScreenRecognizer.dispose();
    super.dispose();
  }

  void _goToLoginScreen() {
    context.router.replace(const LoginRoute());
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
              // Watch the provider to keep it alive
              Visibility(visible: false, child: Text(ref.watch(signUpScreenProvider).hashCode.toString())),
              const Spacer(),
              Text(
                "Sign up",
                style: AppTextStyle.displayLarge.copyWith(fontWeight: AppFontWeight.semiBold, letterSpacing: 0),
              ),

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
                      onChanged: (currentEmail) => ref.read(signUpScreenProvider.notifier).updateEmail(currentEmail),
                    ),
                    AppTextField(
                      hintText: "Password",
                      controller: passwordController,
                      obscureText: obscurePassword,
                      keyboardType: TextInputType.visiblePassword,
                      toggleVisibility: () => setState(() => obscurePassword = !obscurePassword),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password required";
                        }
                        if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                      onChanged: (pass) => ref.read(signUpScreenProvider.notifier).updatePassword(pass),
                    ),
                    AppTextField(
                      hintText: "First Name",
                      controller: firstNameController,
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "First name required";
                        }
                        if (RegExp(r'[0-9]').hasMatch(value)) {
                          return "No way that's your name";
                        }

                        return null;
                      },
                      onChanged: (name) => ref.read(signUpScreenProvider.notifier).updateFirstName(name),
                    ),

                    AppTextField(
                      hintText: "Last Name",
                      controller: lastNameController,
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Last name required";
                        }
                        if (RegExp(r'[0-9]').hasMatch(value)) {
                          return "No way that's your name";
                        }

                        return null;
                      },
                      onChanged: (name) => ref.read(signUpScreenProvider.notifier).updateLastName(name),
                    ),
                    AppTextField(
                      hintText: "Phone Number",
                      controller: phonNumberController,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Phone number required";
                        }
                        if (RegExp(r'[a-z]').hasMatch(value) || RegExp(r'[A-Z]').hasMatch(value)) {
                          return "Really? Alphabets in your phone number?";
                        }

                        return null;
                      },
                      onChanged: (phoneNumber) =>
                          ref.read(signUpScreenProvider.notifier).updatePhoneNumber(phoneNumber),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 32.h),

              PrimaryButton(
                label: "Sign up",
                isLoading: ref.watch(signUpScreenProvider).isLoading,
                fill: true,
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    ref.read(signUpScreenProvider.notifier).signUp();
                  }
                },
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
                onTap: () {},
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
                  text: "Already have an account? ",
                  style: AppTextStyle.bodyLarge.copyWith(color: AppColors.textPrimary, letterSpacing: 0),
                  children: [
                    TextSpan(
                      text: "Log in",
                      recognizer: _goToLoginScreenRecognizer,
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
