import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:personal_finance_assistant/src/app/app.dart';
import 'package:personal_finance_assistant/src/core/core.dart';
import 'package:personal_finance_assistant/src/core/storage/balance_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light, // For Android
      statusBarBrightness: Brightness.dark, // For iOS
    ),
  );

  // Initialize app config setup early for logging
  if (kReleaseMode) {
    try {
      // FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);

      await dotenv.load(fileName: ".env.prod");

      // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    } catch (e) {
      debugPrint('Warning: .env.prod not found or failed to load: $e');
    }
  }

  if (kDebugMode) {
    try {
      await dotenv.load(fileName: ".env.dev");

      // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    } catch (e) {
      debugPrint('Warning: .env.dev not found or failed to load: $e');
    }
  }

  final config = AppConfig.fromEnv();

  await Supabase.initialize(url: config.supabaseUrl, anonKey: config.supabaseAnonKey);

  final logger = LoggerService(config.flavor);

  // Capture Flutter framework errors
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    logger.e("Flutter Error", details.exception, details.stack);
  };

  await warmUpFont('SFProRounded');

  await BalanceStorage.init();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);
}
