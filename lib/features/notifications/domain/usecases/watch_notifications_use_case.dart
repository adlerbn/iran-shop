import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';

@injectable
class WatchNotificationsUseCase {
  const WatchNotificationsUseCase(this._source);
  final NotificationsRepository _source;

  Stream<List<AppNotification>> call() => _source.watchNotifications();
}
