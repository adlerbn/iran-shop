import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';

AppNotification mapRemoteNotification(RemoteMessage message) {
  final data = message.data;
  final typeStr = (data['type'] as String?) ?? 'general';
  final type = NotificationType.values.firstWhere(
    (t) => t.name == typeStr,
    orElse: () => NotificationType.general,
  );
  return AppNotification(
    id: message.messageId ?? 'fcm-${DateTime.now().microsecondsSinceEpoch}',
    title:
        message.notification?.title ??
        data['title']?.toString() ??
        appLanguage.strings.newNotification,
    body: message.notification?.body ?? data['body']?.toString() ?? '',
    type: type,
    receivedAt: message.sentTime ?? DateTime.now(),
    isRead: false,
    productId: int.tryParse('${data['productId'] ?? ''}'),
    topicId: data['topicId'] as String?,
  );
}
