import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/src/app/app.dart';

void main() async {
  await bootstrap();

  runApp(ProviderScope(child: const PersonalFinanceAssistant()));
}
