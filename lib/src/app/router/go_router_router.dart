/* 
  Backup GoRouter configuration mirroring `AutoRouterRouter`.
  Keep commented so it can be re-enabled if you switch to `go_router`.
*/

// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:starter_kit_supabase_version/src/app/splash_screen.dart';
// import 'package:starter_kit_supabase_version/src/app/router/app_routes.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:starter_kit_supabase_version/src/core/utils/constants.dart';
// import 'package:starter_kit_supabase_version/src/features/auth/data/data_sources/session_manager.dart';
// import 'package:starter_kit_supabase_version/src/features/auth/data/models/auth_session_state.dart';
// import 'package:starter_kit_supabase_version/src/shared/widgets/app_bottom_nav_bar.dart';
// import 'package:starter_kit_supabase_version/src/features/home/presentation/screens/feed_page.dart';
// import 'package:starter_kit_supabase_version/src/features/home/presentation/screens/home_screen.dart';
// import 'package:starter_kit_supabase_version/src/features/auth/presentation/screens/login_screen.dart';
// import 'package:starter_kit_supabase_version/src/features/auth/presentation/screens/sign_up_screen.dart';
// import 'package:starter_kit_supabase_version/src/features/home/presentation/screens/profile_screen.dart';
// import 'package:starter_kit_supabase_version/src/features/home/presentation/screens/notification_screen.dart';

// part 'go_router_router.g.dart';

// @riverpod
// GoRouter appRouter(Ref ref) {
//   final isLoggedIn = ref.watch(sessionManagerProvider).value;

//   String? redirect(BuildContext context, GoRouterState state) {
//     final loggedIn = isLoggedIn.toString() == AuthSessionState.authenticated.toString();
//     final goingToAuth =
//         state.matchedLocation == AppRoutes.loginScreen ||
//         state.matchedLocation == AppRoutes.signupScreen;
//     if (!loggedIn && !goingToAuth) return AppRoutes.loginScreen;
//     if (loggedIn && goingToAuth) return AppRoutes.mainEntryPoint;
//     return null;
//   }

//   return GoRouter(
//     initialLocation: AppRoutes.splashScreen,
//     debugLogDiagnostics: true,
//     navigatorKey: Constants.rootNavigatorKey,
//     redirect: redirect,
//     routes: [
//       // auth routes
//       GoRoute(path: AppRoutes.loginScreen, builder: (context, state) => const LoginScreen()),
//       GoRoute(path: AppRoutes.signupScreen, builder: (context, state) => const SignUpScreen()),

//       // main app routes
//       GoRoute(path: AppRoutes.homeScreen, builder: (context, state) => const HomeScreen()),
//       GoRoute(path: AppRoutes.feedPage, builder: (context, state) => const FeedPage()),
//       GoRoute(
//         path: AppRoutes.notificationScreen,
//         builder: (context, state) => const NotificationScreen(),
//       ),
//       GoRoute(path: AppRoutes.profileScreen, builder: (context, state) => const ProfileScreen()),

//       // guarded main entry (represented here as a normal route; guard handled in `redirect` above)
//       GoRoute(path: AppRoutes.mainEntryPoint, builder: (context, state) => const AppBottomNavBar()),

//       // splash
//       GoRoute(path: AppRoutes.splashScreen, builder: (context, state) => const SplashScreen()),
//     ],
//     errorBuilder: (context, state) => Scaffold(body: Center(child: Text(state.error.toString()))),
//   );
// }
