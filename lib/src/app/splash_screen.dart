import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/src/app/app.dart';
import 'package:personal_finance_assistant/src/features/auth/auth.dart';

@RoutePage()
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(sessionManagerProvider);

    authState.when(
      loading: () {},
      data: (state) {
        state.when(
          authenticated: (_) => _navigate(context, AppBottomNavRoute()),
          unauthenticated: () => _navigate(context, LoginRoute()),
        );
      },
      error: (_, __) => _navigate(context, LoginRoute()),
    );

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome to the Mobile App Personal Finance Assistant",
              textAlign: TextAlign.center,
              style: AppTextStyle.headlineLarge,
            ),
          ],
        ),
      ),
    );
  }

  void _navigate(BuildContext context, PageRouteInfo route) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.router.replaceAll([route]);
    });
  }
}
