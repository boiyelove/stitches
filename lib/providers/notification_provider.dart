import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_provider.g.dart';

@riverpod
FlutterLocalNotificationsPlugin notificationPlugin(NotificationPluginRef ref) {
  final plugin = FlutterLocalNotificationsPlugin();
  
  const initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
  const initializationSettingsIOS = DarwinInitializationSettings();
  const initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
    iOS: initializationSettingsIOS,
  );
  
  plugin.initialize(initializationSettings);
  
  return plugin;
}

@riverpod
class NotificationService extends _$NotificationService {
  @override
  Future<void> build() async {
    await ref.watch(notificationPluginProvider).initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
    );
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
  }) async {
    final plugin = ref.read(notificationPluginProvider);
    
    final difference = scheduledTime.difference(DateTime.now());
    if (difference.isNegative) return;
    
    await Future.delayed(difference, () async {
      await plugin.show(
        id,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'tweet_channel',
            'Tweet Notifications',
            channelDescription: 'Notifications for scheduled tweets',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );
    });
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    final plugin = ref.read(notificationPluginProvider);
    
    await plugin.show(
      id,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'tweet_channel',
          'Tweet Notifications',
          channelDescription: 'Notifications for scheduled tweets',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  Future<void> cancelNotification(int id) async {
    final plugin = ref.read(notificationPluginProvider);
    await plugin.cancel(id);
  }

  Future<void> cancelAllNotifications() async {
    final plugin = ref.read(notificationPluginProvider);
    await plugin.cancelAll();
  }
}
