// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i9;
import 'package:flutter/material.dart' as _i10;
import 'package:personal_finance_assistant/src/app/splash_screen.dart' as _i7;
import 'package:personal_finance_assistant/src/features/auth/presentation/screens/login_screen.dart'
    as _i3;
import 'package:personal_finance_assistant/src/features/auth/presentation/screens/sign_up_screen.dart'
    as _i6;
import 'package:personal_finance_assistant/src/features/home/presentation/screens/home_screen.dart'
    as _i2;
import 'package:personal_finance_assistant/src/features/home/presentation/screens/notification_screen.dart'
    as _i4;
import 'package:personal_finance_assistant/src/features/home/presentation/screens/profile_screen.dart'
    as _i5;
import 'package:personal_finance_assistant/src/features/home/presentation/screens/transaction_history.dart'
    as _i8;
import 'package:personal_finance_assistant/src/shared/widgets/app_bottom_nav_bar.dart'
    as _i1;

/// generated route for
/// [_i1.AppBottomNavBar]
class AppBottomNavRoute extends _i9.PageRouteInfo<AppBottomNavRouteArgs> {
  AppBottomNavRoute({
    _i10.Key? key,
    int initialIndex = 0,
    List<_i9.PageRouteInfo>? children,
  }) : super(
         AppBottomNavRoute.name,
         args: AppBottomNavRouteArgs(key: key, initialIndex: initialIndex),
         initialChildren: children,
       );

  static const String name = 'AppBottomNavRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AppBottomNavRouteArgs>(
        orElse: () => const AppBottomNavRouteArgs(),
      );
      return _i1.AppBottomNavBar(
        key: args.key,
        initialIndex: args.initialIndex,
      );
    },
  );
}

class AppBottomNavRouteArgs {
  const AppBottomNavRouteArgs({this.key, this.initialIndex = 0});

  final _i10.Key? key;

  final int initialIndex;

  @override
  String toString() {
    return 'AppBottomNavRouteArgs{key: $key, initialIndex: $initialIndex}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AppBottomNavRouteArgs) return false;
    return key == other.key && initialIndex == other.initialIndex;
  }

  @override
  int get hashCode => key.hashCode ^ initialIndex.hashCode;
}

/// generated route for
/// [_i2.HomeScreen]
class HomeRoute extends _i9.PageRouteInfo<void> {
  const HomeRoute({List<_i9.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomeScreen();
    },
  );
}

/// generated route for
/// [_i3.LoginScreen]
class LoginRoute extends _i9.PageRouteInfo<void> {
  const LoginRoute({List<_i9.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i3.LoginScreen();
    },
  );
}

/// generated route for
/// [_i4.NotificationScreen]
class NotificationRoute extends _i9.PageRouteInfo<void> {
  const NotificationRoute({List<_i9.PageRouteInfo>? children})
    : super(NotificationRoute.name, initialChildren: children);

  static const String name = 'NotificationRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i4.NotificationScreen();
    },
  );
}

/// generated route for
/// [_i5.ProfileScreen]
class ProfileRoute extends _i9.PageRouteInfo<void> {
  const ProfileRoute({List<_i9.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i5.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i6.SignUpScreen]
class SignUpRoute extends _i9.PageRouteInfo<void> {
  const SignUpRoute({List<_i9.PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i6.SignUpScreen();
    },
  );
}

/// generated route for
/// [_i7.SplashScreen]
class SplashRoute extends _i9.PageRouteInfo<void> {
  const SplashRoute({List<_i9.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i7.SplashScreen();
    },
  );
}

/// generated route for
/// [_i8.TransactionHistoryPage]
class TransactionHistoryRoute extends _i9.PageRouteInfo<void> {
  const TransactionHistoryRoute({List<_i9.PageRouteInfo>? children})
    : super(TransactionHistoryRoute.name, initialChildren: children);

  static const String name = 'TransactionHistoryRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i8.TransactionHistoryPage();
    },
  );
}
