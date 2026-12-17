import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _ready = false;
  static int _counter = 0;

  static bool enabled = true;

  static Future<void> init() async {
    if (kIsWeb) return;
    try {
      await _plugin.initialize(const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ));
      await _plugin
          .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
      _ready = true;
    } catch (e) {
      debugPrint('Notifications are not available on this platform: $e');
    }
  }

  static Future<void> show(String title, String body) async {
    if (!_ready || !enabled) return;
    try {
      await _plugin.show(
        _counter++,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'catalog_channel',
            'Catalog Notifications',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );
    } catch (e) {
      debugPrint('Failed to send notification: $e');
    }
  }
}
