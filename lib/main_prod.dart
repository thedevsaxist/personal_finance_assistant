import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/src/app/app.dart';
import 'package:personal_finance_assistant/src/core/core.dart';

import 'src/core/logger/riverpod_logger.dart';

void main() async {
  await bootstrap();

  final config = AppConfig.fromEnv();
  final loggerService = LoggerService(config.flavor);

  runApp(
    ProviderScope(
      observers: [RiverpodLogger(logger: loggerService.logger)],
      child: const PersonalFinanceAssistant(),
    ),
  );
}
