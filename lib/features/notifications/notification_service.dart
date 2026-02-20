import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool isRead;
  final String? caseId;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isRead = false,
    this.caseId,
  });

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      title: title,
      body: body,
      timestamp: timestamp,
      isRead: isRead ?? this.isRead,
      caseId: caseId,
    );
  }
}

class NotificationService {
  final List<NotificationModel> _notifications = [];

  List<NotificationModel> get notifications => _notifications;

  void addNotification({
    required String title,
    required String body,
    String? caseId,
  }) {
    final notification = NotificationModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      body: body,
      timestamp: DateTime.now(),
      caseId: caseId,
    );
    _notifications.insert(0, notification);
  }

  void markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    }
  }

  void clearAll() {
    _notifications.clear();
  }

  int get unreadCount => _notifications.where((n) => !n.isRead).length;
}

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

class NotificationListNotifier extends StateNotifier<List<NotificationModel>> {
  NotificationListNotifier(this.ref) : super([]);

  final Ref ref;

  void loadNotifications() {
    state = ref.read(notificationServiceProvider).notifications;
  }

  void addNotification({required String title, required String body, String? caseId}) {
    ref.read(notificationServiceProvider).addNotification(
          title: title,
          body: body,
          caseId: caseId,
        );
    loadNotifications();
  }

  void markAsRead(String id) {
    ref.read(notificationServiceProvider).markAsRead(id);
    loadNotifications();
  }

  void clearAll() {
    ref.read(notificationServiceProvider).clearAll();
    loadNotifications();
  }
}

final notificationListProvider = StateNotifierProvider<NotificationListNotifier, List<NotificationModel>>((ref) {
  return NotificationListNotifier(ref);
});

final unreadCountProvider = Provider<int>((ref) {
  return ref.watch(notificationServiceProvider).unreadCount;
});
