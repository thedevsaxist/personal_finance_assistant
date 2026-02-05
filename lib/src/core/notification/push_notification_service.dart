import 'package:firebase_messaging/firebase_messaging.dart';
import 'local_notification_service.dart';

class PushNotificationService {
  PushNotificationService._();

  static final instance = PushNotificationService._();

  final _messaging = FirebaseMessaging.instance;

  Future<void> init() async {
    // Request permissions
    await _messaging.requestPermission(alert: true, badge: true, sound: true);

    // Get the token for backend
    await _handleToken();

    // Listen to messages in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final title = message.notification?.title ?? '';
      final body = message.notification?.body ?? '';

      if (title.isNotEmpty || body.isNotEmpty) {
        LocalNotificationService.instance.show(title: title, body: body);
      }
    });

    // App opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      // Handle deep linking here if you want
    });

    // App opened from terminated
    final initial = await _messaging.getInitialMessage();
    if (initial != null) {
      // Handle deep link
    }
  }

  Future<String?> _handleToken() async {
    final token = await _messaging.getToken();
    // Handle calling endpoint to pass the token

    return token;
  }
}
