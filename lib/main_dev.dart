import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:starter_kit_supabase_version/src/app/app.dart';

void main() async {
  await bootstrap();

  runApp(ProviderScope(child: const MainProjectFile()));
}
