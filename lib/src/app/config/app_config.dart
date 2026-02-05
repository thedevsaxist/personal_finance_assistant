import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_config.g.dart';

@riverpod
AppConfig appConfig(Ref ref) {
  return AppConfig.fromEnv();
}

enum AppFlavor { dev, staging, prod }

class AppConfig {
  final String apiBaseUrl;
  final String supabaseUrl;
  final String supabaseAnonKey;
  final AppFlavor flavor;

  AppConfig({required this.apiBaseUrl, required this.supabaseUrl, required this.supabaseAnonKey, required this.flavor});

  factory AppConfig.fromEnv() {
    final apiBaseUrl = dotenv.env["BASE_URL"] ?? "";
    final supabaseUrl = dotenv.env["SUPABASE_URL"] ?? "";
    final supabaseAnonKey = dotenv.env["SUPABASE_ANON_KEY"] ?? "";
    final flavorString = dotenv.env["FLAVOR"] ?? "dev";

    final flavor = AppFlavor.values.firstWhere((e) => e.name == flavorString, orElse: () => AppFlavor.dev);

    return AppConfig(
      apiBaseUrl: apiBaseUrl,
      supabaseUrl: supabaseUrl,
      supabaseAnonKey: supabaseAnonKey,
      flavor: flavor,
    );
  }
}
