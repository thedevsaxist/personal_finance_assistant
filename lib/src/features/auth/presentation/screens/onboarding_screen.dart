import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:personal_finance_assistant/src/app/theme/app_colors.dart';
import 'package:personal_finance_assistant/src/app/theme/font_weights.dart';
import 'package:personal_finance_assistant/src/app/theme/text_styles.dart';
import 'package:personal_finance_assistant/src/features/auth/presentation/notifiers/sign_up_notifier.dart';
import 'package:personal_finance_assistant/src/shared/widgets/app_text_field.dart';
import 'package:personal_finance_assistant/src/shared/widgets/primary_button.dart';

@RoutePage()
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController occupationController = TextEditingController();
  final TextEditingController balanceController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Pre-fill if values already exist in state (unlikely but good for consistency)
    final state = ref.read(signUpScreenProvider);
    firstNameController.text = state.firstName;
    lastNameController.text = state.lastName;
    phoneNumberController.text = state.phoneNumber;
    if (state.age > 0) ageController.text = state.age.toString();
    occupationController.text = state.occupation;
    if (state.balance > 0) balanceController.text = state.balance.toString();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signUpScreenProvider);

    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Complete Your Profile",
                style: AppTextStyle.displayMedium.copyWith(
                  fontWeight: AppFontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "Just a few more details to get you started on your financial journey.",
                style: AppTextStyle.bodyLarge.copyWith(color: AppColors.textSecondary),
              ),
              SizedBox(height: 32.h),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    AppTextField(
                      hintText: "First Name",
                      controller: firstNameController,
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) return "First name required";
                        return null;
                      },
                      onChanged: (val) => ref.read(signUpScreenProvider.notifier).updateFirstName(val),
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(
                      hintText: "Last Name",
                      controller: lastNameController,
                      keyboardType: TextInputType.name,
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Last name required";
                        return null;
                      },
                      onChanged: (val) => ref.read(signUpScreenProvider.notifier).updateLastName(val),
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(
                      hintText: "Phone Number",
                      controller: phoneNumberController,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) return "Phone number required";
                        return null;
                      },
                      onChanged: (val) => ref.read(signUpScreenProvider.notifier).updatePhoneNumber(val),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: AppTextField(
                            hintText: "Age",
                            controller: ageController,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) return "Required";
                              if (int.tryParse(value) == null) return "Invalid";
                              return null;
                            },
                            onChanged: (val) {
                              final age = int.tryParse(val) ?? 0;
                              ref.read(signUpScreenProvider.notifier).updateAge(age);
                            },
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          flex: 2,
                          child: AppTextField(
                            hintText: "Occupation",
                            controller: occupationController,
                            keyboardType: TextInputType.text,
                            validator: (value) {
                              if (value == null || value.isEmpty) return "Occupation required";
                              return null;
                            },
                            onChanged: (val) => ref.read(signUpScreenProvider.notifier).updateOccupation(val),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    Container(
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(25),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: AppColors.primary.withAlpha(50)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.account_balance_wallet_outlined, color: AppColors.primary),
                              SizedBox(width: 8.w),
                              Text(
                                "Starting Account Balance",
                                style: AppTextStyle.titleMedium.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: AppFontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            "This helps us track your finances from day one. We use this to calculate your net worth and provide accurate insights.",
                            style: AppTextStyle.bodyMedium.copyWith(color: AppColors.textSecondary),
                          ),
                          SizedBox(height: 16.h),
                          AppTextField(
                            hintText: "Current Balance (e.g., 5,000)",
                            controller: balanceController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            validator: (value) {
                              if (value == null || value.isEmpty) return "Balance required";
                              if (double.tryParse(value) == null) return "Invalid amount";
                              return null;
                            },
                            onChanged: (val) {
                              final balance = double.tryParse(val) ?? 0.0;
                              ref.read(signUpScreenProvider.notifier).updateBalance(balance);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 48.h),
              PrimaryButton(
                label: "Complete Sign Up",
                isLoading: state.isLoading,
                fill: true,
                onTap:(ref.watch(signUpScreenProvider).firstName.isNotEmpty &&
                        ref.watch(signUpScreenProvider).lastName.isNotEmpty &&
                        ref.watch(signUpScreenProvider).phoneNumber.isNotEmpty &&
                        ref.watch(signUpScreenProvider).age > 0 &&
                        ref.watch(signUpScreenProvider).occupation.isNotEmpty &&
                        ref.watch(signUpScreenProvider).balance > 0)
                    ?  () {
                  if (formKey.currentState!.validate()) {
                    ref.read(signUpScreenProvider.notifier).signUp();
                  }
                }:null,
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }
}
