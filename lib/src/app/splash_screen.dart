import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';
import 'package:starter_kit_supabase_version/src/features/auth/auth.dart';

@RoutePage()
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final authState = ref.watch(sessionManagerProvider);

    ref.listen(sessionManagerProvider, (prev, next) {
      next.when(
        loading: () => null, // just show the loading indicator below
        data: (state) {
          state.when(
            authenticated: (_) => WidgetsBinding.instance.addPostFrameCallback((_) {
              context.router.replaceAll([AppBottomNavRoute()]);
            }),
            unauthenticated: () => WidgetsBinding.instance.addPostFrameCallback((_) {
              context.router.replaceAll([LoginRoute()]);
            }),
          );
        },
        error: (_, __) => WidgetsBinding.instance.addPostFrameCallback((_) {
          context.router.replaceAll([LoginRoute()]);
        }),
      );
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome to the Mobile App Starter Kit Supabase Version",
              textAlign: TextAlign.center,
              style: AppTextStyle.headlineLarge,
            ),
          ],
        ),
      ),
    );
  }
}
