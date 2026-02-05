import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';
import 'package:starter_kit_supabase_version/src/features/auth/auth.dart';

class AuthGuard extends AutoRouteGuard {
  final Ref ref;

  AuthGuard(this.ref);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authState = ref.read(sessionManagerProvider);

    authState.when(
      loading: () {
        // Block navigation until auth resolves
        resolver.next(false);
      },
      data: (state) {
        state.when(
          unauthenticated: () => resolver.redirectUntil(const LoginRoute()),
          authenticated: (_) => resolver.next(true),
        );
      },
      error: (error, stackTrace) {
        debugPrint("Error in auth guard $error \n\n$stackTrace");
        resolver.redirectUntil(const LoginRoute());
      },
    );
  }
}
