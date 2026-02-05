import 'package:flutter/widgets.dart';
import 'package:starter_kit_supabase_version/src/core/l10n/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
