part of 'notifications_bloc.dart';

sealed class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object?> get props => [];
}

final class NotificationsStarted extends NotificationsEvent {
  const NotificationsStarted();
}

final class _NotificationsUpdated extends NotificationsEvent {
  const _NotificationsUpdated(this.items);

  final List<AppNotification> items;

  @override
  List<Object?> get props => [items];
}

final class NotificationTapped extends NotificationsEvent {
  const NotificationTapped(this.notification);

  final AppNotification notification;

  @override
  List<Object?> get props => [notification];
}

final class NotificationSimulated extends NotificationsEvent {
  const NotificationSimulated({
    required this.type,
    this.productId,
    this.topicId,
  });

  final NotificationType type;
  final int? productId;
  final String? topicId;

  @override
  List<Object?> get props => [type, productId, topicId];
}

final class NotificationsMarkedAllRead extends NotificationsEvent {
  const NotificationsMarkedAllRead();
}
