part of '../notifications_bloc.dart';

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
