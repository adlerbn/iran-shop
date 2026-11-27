import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/notifications/domain/services/notification_service.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';

@injectable
class OpenNotificationUseCase {
  const OpenNotificationUseCase(this._source);
  final NotificationService _source;

  Future<void> call(AppNotification notification) =>
      _source.openNotification(notification);
}
