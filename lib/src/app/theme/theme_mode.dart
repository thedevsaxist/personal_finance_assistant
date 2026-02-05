import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/core/core.dart';

part 'theme_mode.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeNotifier extends _$ThemeModeNotifier {
  late final LocalStorage _prefs;

  @override
  FutureOr<ThemeMode> build() async {
    _prefs = await ref.watch(localStorageProvider.future);

    final savedValue = _prefs.getString(Constants.themeKey);

    switch (savedValue) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.light; //TODO: switch to system before pushing to  github
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(Constants.themeKey, _themeModeToString(mode));
    state = AsyncData(mode);
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      default:
        return 'system';
    }
  }
}
