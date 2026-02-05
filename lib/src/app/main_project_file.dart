// TODO: Rename this file and it's class to match with the name of the project you're working on

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';
import 'package:starter_kit_supabase_version/src/core/core.dart';
import 'package:starter_kit_supabase_version/src/features/auth/auth.dart';

class MainProjectFile extends ConsumerWidget {
  const MainProjectFile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    // final router = ref.watch(appRouterProvider);    // GoRouter route provider
    final appRouter = ref.watch(routerProvider); // Auto route router provider

    final isDarkMode = themeMode.value == ThemeMode.dark;
    configureEasyLoading(isDarkMode: isDarkMode);

    // Listen to session changes and navigate accordingly. SessionManager
    // uses secure storage to load existing tokens, so this will redirect
    // based on whether a valid token exists.
    ref.listen<AsyncValue<AuthSessionState>>(sessionManagerProvider, (previous, next) {
      next.when(
        data: (state) {
          state.when(
            authenticated: (_) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                // replace the whole stack with the main bottom nav
                final appRouter = ref.read(routerProvider);
                appRouter.replaceAll([AppBottomNavRoute()]);
              });
            },
            unauthenticated: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                final appRouter = ref.read(routerProvider);
                appRouter.replaceAll([LoginRoute()]);
              });
            },
          );
        },
        loading: () {},
        error: (_, __) {},
      );
    });

    return themeMode.when(
      data: (themeMode) {
        return ScreenUtilInit(
          designSize: const Size(428, 926),
          minTextAdapt: true,
          builder: (context, child) {
            return MaterialApp.router(
              title: 'Flutter App Starter Kit Supabase Version',
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              // routerConfig: router,    // uncomment this when using GoRouter
              routeInformationParser: appRouter.defaultRouteParser(),
              routeInformationProvider: appRouter.routeInfoProvider(),
              routerDelegate: appRouter.delegate(navigatorObservers: () => []),
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,
              builder: (context, child) {
                if (child == null) return const SizedBox.shrink();

                final easyLoadingBuilder = EasyLoading.init();

                /// Prevent app from scaling with device font
                return easyLoadingBuilder(
                  context,
                  MediaQuery(
                    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),

                    child: GlobalLoadingListener(navigatorKey: Constants.rootNavigatorKey, child: child),
                  ),
                );
              },
            );
          },
        );
      },
      loading: () => const MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      error: (err, _) => MaterialApp(
        home: Scaffold(body: Center(child: Text(err.toString()))),
      ),
    );
  }
}
