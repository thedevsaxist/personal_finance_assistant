import 'package:share_plus/share_plus.dart';

void shareText(String text) {
  SharePlus.instance.share(
    ShareParams(text: text)
  );
}
