part of '../notifications_bloc.dart';

final class _NotificationsUpdated extends NotificationsEvent {
  const _NotificationsUpdated(this.items);

  final List<AppNotification> items;

  @override
  List<Object?> get props => [items];
}
