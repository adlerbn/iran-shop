import 'package:iran_shop_hub/features/notifications/domain/services/notification_service.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';
import 'package:iran_shop_hub/features/notifications/domain/repositories/notifications_repository.dart';

@Singleton(as: NotificationService)
class PushNotificationService implements NotificationService {
  PushNotificationService({
    required this._repository,
    required this._analytics,
    required this._firebaseAvailable,
  });

  final NotificationsRepository _repository;
  final AnalyticsService _analytics;
  final bool _firebaseAvailable;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  final StreamController<String> _routeController =
      StreamController<String>.broadcast();
  StreamSubscription<RemoteMessage>? _fcmSub;
  StreamSubscription<RemoteMessage>? _fcmOpenSub;

  @override
  Stream<String> get navigationRoutes => _routeController.stream;

  static const _channelId = 'iran_shop_hub_channel';
  static String get _channelName => appLanguage.strings.shopNotifications;

  @override
  Future<String?> initialize() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinInit = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: darwinInit,
    );

    try {
      await _localNotifications.initialize(
        settings: initSettings,
        onDidReceiveNotificationResponse: (details) {
          final payload = details.payload;
          if (payload != null && payload.isNotEmpty) {
            _handleRawPayloadTap(payload);
          }
        },
      );

      final androidPlugin = _localNotifications
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.createNotificationChannel(
        AndroidNotificationChannel(
          _channelId,
          _channelName,
          description: appLanguage.strings.productUpdatesOffersAndAccountNotifications,
          importance: Importance.high,
        ),
      );
    } catch (e) {
      debugPrint('LocalNotifications init skipped: $e');
    }

    if (_firebaseAvailable) {
      try {
        await FirebaseMessaging.instance.requestPermission();
        _fcmSub = FirebaseMessaging.onMessage.listen(_onFcmForegroundMessage);
        _fcmOpenSub =
            FirebaseMessaging.onMessageOpenedApp.listen(_onFcmMessageOpened);
        final initialMsg = await FirebaseMessaging.instance.getInitialMessage();
        if (initialMsg != null) {
          final notification = _mapRemoteMessage(initialMsg);
          await _recordRemoteOpen(notification);
          return routeForNotification(notification);
        }
      } catch (e) {
        debugPrint('FCM setup fallback: $e');
      }
    }
    return null;
  }

  Future<void> _onFcmForegroundMessage(RemoteMessage message) async {
    final notification = _mapRemoteMessage(message);
    await receiveNotification(notification);
  }

  Future<void> _onFcmMessageOpened(RemoteMessage message) async {
    final notification = _mapRemoteMessage(message);
    await _recordRemoteOpen(notification);
    _routeController.add(routeForNotification(notification));
  }

  Future<void> _recordRemoteOpen(AppNotification notification) async {
    await _repository.addNotification(notification.copyWith(isRead: true));
    await _analytics.logNotificationOpened(
      notificationId: notification.id,
      type: notification.type.name,
    );
  }

  AppNotification _mapRemoteMessage(RemoteMessage message) {
    final data = message.data;
    final typeStr = (data['type'] as String?) ?? 'general';
    final type = NotificationType.values.firstWhere(
      (t) => t.name == typeStr,
      orElse: () => NotificationType.general,
    );
    return AppNotification(
      id: message.messageId ?? 'fcm-${DateTime.now().microsecondsSinceEpoch}',
      title: message.notification?.title ?? appLanguage.strings.newNotification,
      body: message.notification?.body ?? '',
      type: type,
      receivedAt: DateTime.now(),
      isRead: false,
      productId: int.tryParse('${data['productId'] ?? ''}'),
      topicId: data['topicId'] as String?,
    );
  }

  @override
  Future<void> receiveNotification(
    AppNotification notification, {
    bool showSystemBanner = true,
  }) async {
    await _repository.addNotification(notification);
    await _analytics.logNotificationReceived(
      notificationId: notification.id,
      type: notification.type.name,
    );

    if (showSystemBanner) {
      try {
        final payload = jsonEncode({
          'id': notification.id,
          'type': notification.type.name,
          'productId': notification.productId,
          'topicId': notification.topicId,
        });
        await _localNotifications.show(
          id: notification.id.hashCode & 0x7FFFFFFF,
          title: notification.title,
          body: notification.body,
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              _channelId,
              _channelName,
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: const DarwinNotificationDetails(),
          ),
          payload: payload,
        );
      } catch (e) {
        debugPrint('Local notification show skipped: $e');
      }
    }
  }

  @override
  Future<void> openNotification(AppNotification notification) async {
    await _repository.markAsRead(notification.id);
    await _analytics.logNotificationOpened(
      notificationId: notification.id,
      type: notification.type.name,
    );
    _routeController.add(routeForNotification(notification));
  }

  static String routeForNotification(AppNotification notification) {
    return switch (notification.type) {
      NotificationType.product =>
        notification.productId != null
            ? '/products/${notification.productId}'
            : '/products',
      NotificationType.general =>
        '/promo/${notification.topicId ?? 'autumn-festival'}',
      NotificationType.account => '/account',
    };
  }

  void _handleRawPayloadTap(String raw) {
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final type = NotificationType.values.firstWhere(
        (t) => t.name == map['type'],
        orElse: () => NotificationType.general,
      );
      final notification = AppNotification(
        id: (map['id'] as String?) ?? 'local-tap',
        title: '',
        body: '',
        type: type,
        receivedAt: DateTime.now(),
        isRead: true,
        productId: map['productId'] as int?,
        topicId: map['topicId'] as String?,
      );
      openNotification(notification);
    } catch (e) {
      debugPrint('Failed to parse notification payload: $e');
    }
  }

  void dispose() {
    _fcmSub?.cancel();
    _fcmOpenSub?.cancel();
    _routeController.close();
  }
}
