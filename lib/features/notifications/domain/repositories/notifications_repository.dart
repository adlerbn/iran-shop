import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';

abstract interface class NotificationsRepository {
  Stream<List<AppNotification>> watchNotifications();

  Future<void> addNotification(AppNotification notification);

  Future<void> markAsRead(String id);

  Future<void> markAllAsRead();
}
