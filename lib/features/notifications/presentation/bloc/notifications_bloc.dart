import 'package:iran_shop_hub/features/notifications/domain/usecases/receive_notification_use_case.dart';
import 'package:iran_shop_hub/features/notifications/domain/usecases/open_notification_use_case.dart';
import 'package:iran_shop_hub/features/notifications/domain/usecases/mark_all_notifications_read_use_case.dart';
import 'package:iran_shop_hub/features/notifications/domain/usecases/watch_notifications_use_case.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';
part 'events/notifications_started.dart';
part 'events/notifications_updated.dart';
part 'events/notification_tapped.dart';
part 'events/notification_simulated.dart';
part 'events/notifications_marked_all_read.dart';


@injectable
class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc({
    required this._watchNotifications,
    required this._markAllNotificationsRead,
    required this._openNotification,
    required this._receiveNotification,
  })  : super(const NotificationsState()) {
    on<NotificationsStarted>(_onStarted);
    on<_NotificationsUpdated>(_onUpdated);
    on<NotificationTapped>(_onTapped);
    on<NotificationSimulated>(_onSimulated);
    on<NotificationsMarkedAllRead>(_onMarkedAllRead);
  }

  final WatchNotificationsUseCase _watchNotifications;
  final MarkAllNotificationsReadUseCase _markAllNotificationsRead;
  final OpenNotificationUseCase _openNotification;
  final ReceiveNotificationUseCase _receiveNotification;
  StreamSubscription<List<AppNotification>>? _sub;

  void _onStarted(
    NotificationsStarted event,
    Emitter<NotificationsState> emit,
  ) {
    _sub?.cancel();
    _sub = _watchNotifications().listen(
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
    await _openNotification(event.notification);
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
          title: appLanguage.strings.specialOfferOnProduct(event.productId ?? 15),
          body: appLanguage.strings.backInStockTapToSeeProduct,
          type: NotificationType.product,
          receivedAt: now,
          isRead: false,
          productId: event.productId ?? 15,
        ),
      NotificationType.general => AppNotification(
          id: id,
          title: appLanguage.strings.seasonalFestivalUpdate,
          body: appLanguage.strings.todaySDiscountsAreLiveSeeThe,
          type: NotificationType.general,
          receivedAt: now,
          isRead: false,
          topicId: event.topicId ?? 'autumn-festival',
        ),
      NotificationType.account => AppNotification(
          id: id,
          title: appLanguage.strings.securityAndAccountUpdate,
          body: appLanguage.strings.yourMembershipStatusAndPointsHaveBeen,
          type: NotificationType.account,
          receivedAt: now,
          isRead: false,
        ),
    };

    await _receiveNotification(notification);
  }

  Future<void> _onMarkedAllRead(
    NotificationsMarkedAllRead event,
    Emitter<NotificationsState> emit,
  ) async {
    await _markAllNotificationsRead();
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await super.close();
  }
}
