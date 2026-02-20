import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/notification_provider.dart';
import '../models/notification.dart' as models;
import '../widgets/empty_state.dart';
import '../utils/app_colors.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => _loadNotifications());
  }

  void _loadNotifications() {
    final notifications = [
      models.Notification(
        id: '1',
        userId: 'current_user',
        title: 'Outbid Alert',
        message: 'You have been outbid on "Vintage Rolex Submariner"',
        type: 'outbid',
        relatedId: '1',
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      models.Notification(
        id: '2',
        userId: 'current_user',
        title: 'Auction Ending Soon',
        message: '"Limited Edition Sneakers" ends in 1 hour',
        type: 'ending_soon',
        relatedId: '3',
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      models.Notification(
        id: '3',
        userId: 'current_user',
        title: 'New Bid',
        message: 'Someone bid on your "MacBook Pro M3 Max"',
        type: 'new_bid',
        relatedId: '5',
        isRead: true,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
    ];
    ref.read(notificationNotifierProvider.notifier).setNotifications(notifications);
  }

  @override
  Widget build(BuildContext context) {
    final notificationState = ref.watch(notificationNotifierProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Notifications', style: TextStyle(color: AppColors.textDark)),
        centerTitle: true,
        actions: [
          if (notificationState.unreadCount > 0)
            TextButton(
              onPressed: () {
                ref.read(notificationNotifierProvider.notifier).markAllAsRead();
              },
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: notificationState.notifications.isEmpty
          ? const EmptyState(
              icon: Icons.notifications_none,
              title: 'No Notifications',
              message: 'You will receive notifications about bids, auctions, and updates here.',
            )
          : ListView.builder(
              itemCount: notificationState.notifications.length,
              itemBuilder: (context, index) {
                final notification = notificationState.notifications[index];
                return _buildNotificationItem(notification);
              },
            ),
    );
  }

  Widget _buildNotificationItem(models.Notification notification) {
    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        ref.read(notificationNotifierProvider.notifier).deleteNotification(notification.id);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Notification deleted')),
        );
      },
      child: Container(
        color: notification.isRead ? Colors.transparent : AppColors.surface,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: notification.isRead ? AppColors.surface : AppColors.primary,
            child: Icon(
              _getNotificationIcon(notification.type),
              color: notification.isRead ? AppColors.secondary : Colors.white,
            ),
          ),
          title: Text(
            notification.title,
            style: TextStyle(
              fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(notification.message),
              const SizedBox(height: 4),
              Text(
                _formatTime(notification.createdAt),
                style: const TextStyle(fontSize: 12, color: AppColors.secondary),
              ),
            ],
          ),
          onTap: () {
            if (!notification.isRead) {
              ref.read(notificationNotifierProvider.notifier).markAsRead(notification.id);
            }
          },
        ),
      ),
    );
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'outbid':
        return Icons.gavel;
      case 'ending_soon':
        return Icons.timer;
      case 'new_bid':
        return Icons.notifications;
      case 'won':
        return Icons.celebration;
      default:
        return Icons.notifications;
    }
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
