import 'package:injectable/injectable.dart';
import 'package:iran_shop_hub/features/notifications/domain/repositories/notifications_repository.dart';

@injectable
class MarkAllNotificationsReadUseCase {
  const MarkAllNotificationsReadUseCase(this._source);
  final NotificationsRepository _source;

  Future<void> call() => _source.markAllAsRead();
}
