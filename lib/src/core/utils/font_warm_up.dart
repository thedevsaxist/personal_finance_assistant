import 'package:flutter/widgets.dart';

Future<void> warmUpFont(String fontFamily) async {
  final textPainter = TextPainter(
    text: TextSpan(
      text: 'warmup',
      style: TextStyle(fontFamily: fontFamily, fontSize: 16),
    ),
    textDirection: TextDirection.ltr,
  );

  textPainter.layout(); // Forces font loading
}
