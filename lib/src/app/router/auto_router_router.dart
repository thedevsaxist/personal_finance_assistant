import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/src/app/app.dart';
import 'package:personal_finance_assistant/src/core/core.dart';

final routerProvider = Provider<AutoRouterRouter>((ref) {
  final authGuard = AuthGuard(ref);
  return AutoRouterRouter(authGuard);
});

@AutoRouterConfig(replaceInRouteName: 'Screen|Page|Bar,Route')
class AutoRouterRouter extends RootStackRouter {
  final AuthGuard _authGuard;

  AutoRouterRouter(this._authGuard);

  @override
  GlobalKey<NavigatorState> get navigatorKey => Constants.rootNavigatorKey;

  @override
  RouteType get defaultRouteType {
    return RouteType.custom(transitionsBuilder: TransitionsBuilders.noTransition);
  }

  @override
  List<AutoRoute> get routes => [
    // auth routes
    AutoRoute(path: AppRoutes.loginScreen, page: LoginRoute.page),
    AutoRoute(path: AppRoutes.signupScreen, page: SignUpRoute.page),
    AutoRoute(path: AppRoutes.onboardingScreen, page: OnboardingRoute.page),

    // main app routes
    AutoRoute(path: AppRoutes.homeScreen, page: HomeRoute.page),
    AutoRoute(path: AppRoutes.transactionHistoryPage, page: TransactionHistoryRoute.page),
    AutoRoute(path: AppRoutes.notificationScreen, page: NotificationRoute.page),
    AutoRoute(path: AppRoutes.profileScreen, page: ProfileRoute.page),

    AutoRoute(path: AppRoutes.mainEntryPoint, page: AppBottomNavRoute.page, guards: [_authGuard]),

    AutoRoute(path: AppRoutes.splashScreen, page: SplashRoute.page, initial: true),
  ];
}
