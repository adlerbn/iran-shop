import 'package:flutter/foundation.dart';
import 'package:iran_shop_hub/core/analytics/analytics_log_entry.dart';

export 'analytics_log_entry.dart';
export 'firebase_analytics_service.dart';

abstract interface class AnalyticsService {
  ValueListenable<List<AnalyticsLogEntry>> get recentEvents;

  Future<void> logViewProduct({
    required int productId,
    required String productName,
    required String category,
    required int price,
  });

  Future<void> logSearchProduct({
    required String query,
    required int resultsCount,
  });

  Future<void> logAddToFavorites({
    required int productId,
    required String productName,
    required bool added,
  });

  Future<void> logAddToCart({
    required int productId,
    required String productName,
    required int quantity,
    required int price,
  });

  Future<void> logNotificationReceived({
    required String notificationId,
    required String type,
  });

  Future<void> logNotificationOpened({
    required String notificationId,
    required String type,
  });

  Future<void> logAuthEvent({
    required bool isLogin,
    required String userId,
  });
}
