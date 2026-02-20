import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/notification.dart';

part 'notification_provider.g.dart';

class NotificationState {
  final List<Notification> notifications;
  final bool isLoading;
  final int unreadCount;

  NotificationState({
    this.notifications = const [],
    this.isLoading = false,
    this.unreadCount = 0,
  });

  NotificationState copyWith({
    List<Notification>? notifications,
    bool? isLoading,
    int? unreadCount,
  }) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      isLoading: isLoading ?? this.isLoading,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}

@riverpod
class NotificationNotifier extends _$NotificationNotifier {
  @override
  NotificationState build() => NotificationState();

  void setNotifications(List<Notification> notifications) {
    final unread = notifications.where((n) => !n.isRead).length;
    state = state.copyWith(notifications: notifications, unreadCount: unread);
  }

  void addNotification(Notification notification) {
    final notifications = [notification, ...state.notifications];
    final unread = notifications.where((n) => !n.isRead).length;
    state = state.copyWith(notifications: notifications, unreadCount: unread);
  }

  void markAsRead(String notificationId) {
    final notifications = state.notifications.map((n) {
      if (n.id == notificationId) {
        return Notification(
          id: n.id,
          userId: n.userId,
          title: n.title,
          message: n.message,
          type: n.type,
          relatedId: n.relatedId,
          isRead: true,
          createdAt: n.createdAt,
        );
      }
      return n;
    }).toList();
    final unread = notifications.where((n) => !n.isRead).length;
    state = state.copyWith(notifications: notifications, unreadCount: unread);
  }

  void markAllAsRead() {
    final notifications = state.notifications.map((n) => Notification(
          id: n.id,
          userId: n.userId,
          title: n.title,
          message: n.message,
          type: n.type,
          relatedId: n.relatedId,
          isRead: true,
          createdAt: n.createdAt,
        )).toList();
    state = state.copyWith(notifications: notifications, unreadCount: 0);
  }

  void deleteNotification(String notificationId) {
    final notifications = state.notifications.where((n) => n.id != notificationId).toList();
    final unread = notifications.where((n) => !n.isRead).length;
    state = state.copyWith(notifications: notifications, unreadCount: unread);
  }
}
