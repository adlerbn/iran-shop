part of '../notifications_bloc.dart';

final class NotificationTapped extends NotificationsEvent {
  const NotificationTapped(this.notification);

  final AppNotification notification;

  @override
  List<Object?> get props => [notification];
}
