import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/src/app/theme/app_colors.dart';
import 'package:personal_finance_assistant/src/app/theme/text_styles.dart';
import 'package:personal_finance_assistant/src/features/auth/data/data_sources/session_manager.dart';
import 'package:personal_finance_assistant/src/features/auth/data/models/auth_session_state.dart';
import 'package:personal_finance_assistant/src/features/home/presentation/notifiers/profile_screen_notifier.dart';
import 'package:personal_finance_assistant/src/shared/widgets/primary_button.dart';
import 'package:personal_finance_assistant/src/shared/widgets/secondary_button.dart';
import 'package:icons_plus/icons_plus.dart';

import '../../../../core/utils/currency_formatter.dart';

@RoutePage()
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(sessionManagerProvider);
    final notifier = ref.watch(profileScreenProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: authState.when(
        data: (state) => state.when(
          authenticated: (session) {
            final user = session.user;
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 220,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(color: AppColors.primaryLight),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 40),
                            Stack(
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white, width: 3),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 20,
                                        offset: const Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child: user.profileImageUrl != null
                                        ? CachedNetworkImage(
                                            imageUrl: user.profileImageUrl!,
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) => const CircularProgressIndicator(),
                                            errorWidget: (context, url, error) => Container(
                                              color: Colors.white,
                                              child: const Icon(Bootstrap.person_fill, size: 50, color: Colors.grey),
                                            ),
                                          )
                                        : Container(
                                            color: Colors.white,
                                            child: const Icon(Bootstrap.person_fill, size: 50, color: Colors.grey),
                                          ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: GestureDetector(
                                    onTap: notifier.updateProfileImage,
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 5)],
                                      ),
                                      child: Icon(Bootstrap.camera_fill, size: 14, color: AppColors.primary),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Text("${user.firstName} ${user.lastName}", style: AppTextStyle.headlineMedium),
                        Text(user.email, style: AppTextStyle.bodyLarge.copyWith(color: AppColors.textSecondary)),
                        const SizedBox(height: 32),

                        _buildInfoCard("Occupation", user.occupation, Bootstrap.briefcase_fill),
                        const SizedBox(height: 16),
                        _buildInfoCard("Age", "${user.age} years", Bootstrap.calendar_date_fill),
                        const SizedBox(height: 16),
                        _buildInfoCard("Phone", user.phoneNumber, Bootstrap.telephone_fill),
                        const SizedBox(height: 16),
                        _buildInfoCard("Balance", CurrencyFormatter.format(user.balance), Bootstrap.wallet2),

                        const SizedBox(height: 48),

                        PrimaryButton(fill: true, label: "Log out", onTap: notifier.logOut),
                        const SizedBox(height: 16),
                        SecondaryButton(
                          label: "Delete Account",
                          onTap: () => _showDeleteConfirmation(context, notifier),
                          backgroundColor: AppColors.errorBackground,
                          labelColor: AppColors.errorMain,
                          borderColor: AppColors.errorMain.withOpacity(0.2),
                          fill: true,
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
          unauthenticated: () => const Center(child: Text("Not authenticated")),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text("Error: $e")),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyle.bodySmall.copyWith(color: AppColors.textSecondary)),
              Text(value, style: AppTextStyle.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, ProfileScreenNotifier notifier) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Delete Account?"),
        content: const Text(
          "This action is permanent and will delete all your data, including transactions and profile info.",
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              notifier.deleteAccount();
            },
            child: Text("Delete", style: TextStyle(color: AppColors.errorMain)),
          ),
        ],
      ),
    );
  }
}
