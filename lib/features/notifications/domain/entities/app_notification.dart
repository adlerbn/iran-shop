import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/notification_type.dart';

export 'notification_type.dart';

class AppNotification extends Equatable {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.receivedAt,
    required this.isRead,
    this.productId,
    this.topicId,
  });

  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final DateTime receivedAt;
  final bool isRead;
  final int? productId;
  final String? topicId;

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      type: type,
      receivedAt: receivedAt,
      isRead: isRead ?? this.isRead,
      productId: productId,
      topicId: topicId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        body,
        type,
        receivedAt,
        isRead,
        productId,
        topicId,
      ];
}
