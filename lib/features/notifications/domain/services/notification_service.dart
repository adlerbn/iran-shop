import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';

abstract interface class NotificationService {
  Stream<String> get navigationRoutes;
  Future<String?> initialize();
  Future<void> receiveNotification(
    AppNotification notification, {
    bool showSystemBanner = true,
  });
  Future<void> openNotification(AppNotification notification);
}
