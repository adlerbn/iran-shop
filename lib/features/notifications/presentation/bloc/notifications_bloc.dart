import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/notifications/data/services/push_notification_service.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';
import 'package:iran_shop_hub/features/notifications/domain/repositories/notifications_repository.dart';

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

class NotificationsState extends Equatable {
  const NotificationsState({
    this.items = const [],
    this.isLoading = true,
  });

  final List<AppNotification> items;
  final bool isLoading;

  int get unreadCount => items.where((n) => !n.isRead).length;

  NotificationsState copyWith({
    List<AppNotification>? items,
    bool? isLoading,
  }) {
    return NotificationsState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [items, isLoading];
}

@injectable
class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc({
    required this._repository,
    required this._pushService,
  })  : super(const NotificationsState()) {
    on<NotificationsStarted>(_onStarted);
    on<_NotificationsUpdated>(_onUpdated);
    on<NotificationTapped>(_onTapped);
    on<NotificationSimulated>(_onSimulated);
    on<NotificationsMarkedAllRead>(_onMarkedAllRead);
  }

  final NotificationsRepository _repository;
  final PushNotificationService _pushService;
  StreamSubscription<List<AppNotification>>? _sub;

  void _onStarted(
    NotificationsStarted event,
    Emitter<NotificationsState> emit,
  ) {
    _sub?.cancel();
    _sub = _repository.watchNotifications().listen(
          (items) => add(_NotificationsUpdated(items)),
        );
  }

  void _onUpdated(
    _NotificationsUpdated event,
    Emitter<NotificationsState> emit,
  ) {
    emit(state.copyWith(items: event.items, isLoading: false));
  }

  Future<void> _onTapped(
    NotificationTapped event,
    Emitter<NotificationsState> emit,
  ) async {
    await _pushService.openNotification(event.notification);
  }

  Future<void> _onSimulated(
    NotificationSimulated event,
    Emitter<NotificationsState> emit,
  ) async {
    final now = DateTime.now();
    final id = 'sim-${event.type.name}-${now.millisecondsSinceEpoch}';
    final notification = switch (event.type) {
      NotificationType.product => AppNotification(
          id: id,
          title: 'پیشنهاد ویژه محصول #${event.productId ?? 15}',
          body: 'موجودی جدید ثبت شد! برای مشاهده جزئیات و ۳۰۰ تصویر کالا کلیک کنید.',
          type: NotificationType.product,
          receivedAt: now,
          isRead: false,
          productId: event.productId ?? 15,
        ),
      NotificationType.general => AppNotification(
          id: id,
          title: 'اطلاعیه ویژه جشنواره فصلی',
          body: 'تخفیف‌های شگفت‌انگیز امروز فعال شدند. جزئیات کمپین را ببینید.',
          type: NotificationType.general,
          receivedAt: now,
          isRead: false,
          topicId: event.topicId ?? 'autumn-festival',
        ),
      NotificationType.account => AppNotification(
          id: id,
          title: 'به‌روزرسانی امنیتی و حساب کاربری',
          body: 'وضعیت اشتراک و امتیاز حساب کاربری شما بررسی و به‌روزرسانی شد.',
          type: NotificationType.account,
          receivedAt: now,
          isRead: false,
        ),
    };

    await _pushService.receiveNotification(notification);
  }

  Future<void> _onMarkedAllRead(
    NotificationsMarkedAllRead event,
    Emitter<NotificationsState> emit,
  ) async {
    await _repository.markAllAsRead();
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await super.close();
  }
}
