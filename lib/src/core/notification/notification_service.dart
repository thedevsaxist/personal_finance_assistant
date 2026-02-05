import 'local_notification_service.dart';
import 'push_notification_service.dart';

class NotificationService {
  NotificationService._();

  static final instance = NotificationService._();

  Future<void> init() async {
    await LocalNotificationService.instance.init();
    await PushNotificationService.instance.init();
  }
}
