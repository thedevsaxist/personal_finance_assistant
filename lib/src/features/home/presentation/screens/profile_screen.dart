import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/src/features/home/presentation/notifiers/profile_screen_notifier.dart';
import 'package:personal_finance_assistant/src/shared/widgets/primary_button.dart';

@RoutePage()
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = ref.read(profileScreenProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text("PROFILE SCREEN")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [PrimaryButton(label: "Log out", onTap: provider.logOut)],
        ),
      ),
    );
  }
}
