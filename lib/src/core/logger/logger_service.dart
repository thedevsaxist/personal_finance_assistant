import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';

part 'logger_service.g.dart';

@riverpod
LoggerService loggerService(Ref ref) {
  final config = ref.watch(appConfigProvider);
  return LoggerService(config.flavor);
}

class LoggerService {
  late final Logger _logger;

  LoggerService(AppFlavor flavor) {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 0,
        errorMethodCount: 5,
        lineLength: 80,
        colors: flavor == AppFlavor.prod ? true : false,
        printEmojis: true,
        dateTimeFormat: flavor == AppFlavor.prod ? DateTimeFormat.dateAndTime : DateTimeFormat.none,
      ),

      level: flavor == AppFlavor.prod ? Level.error : Level.debug,
    );
  }

  void d(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message, error: error, stackTrace: stackTrace);
    if (kReleaseMode) {
      // FirebaseCrashlytics.instance.log('[DEBUG] $message');
    }
  }

  void i(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
    if (kReleaseMode) {
      // FirebaseCrashlytics.instance.log('[INFO] $message');
    }
  }

  void w(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
    if (kReleaseMode) {
      // FirebaseCrashlytics.instance.log('[WARN] $message');
    }
  }

  void e(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
    if (kReleaseMode) {
      // FirebaseCrashlytics.instance.log('[ERROR] $message');
      // FirebaseCrashlytics.instance.recordError(error ?? message, stackTrace, reason: message);
    }
  }

  /// Log a custom analytics event
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    _logger.i('[Analytics] Event: $name, Params: $parameters');
    if (kReleaseMode) {
      // await FirebaseAnalytics.instance.logEvent(name: name, parameters: parameters);
    }
  }

  /// Set user ID for both Analytics and Crashlytics
  Future<void> setUserId(String userId) async {
    _logger.i('[Logger] Setting User ID: $userId');
    if (kReleaseMode) {
      // await FirebaseCrashlytics.instance.setUserIdentifier(userId);
      // await FirebaseAnalytics.instance.setUserId(id: userId);
    }
  }

  /// Get the internal Logger instance
  Logger get logger => _logger;
}
