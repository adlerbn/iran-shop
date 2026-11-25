import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

class AnalyticsLogEntry extends Equatable {
  const AnalyticsLogEntry({
    required this.name,
    required this.parameters,
    required this.timestamp,
    required this.forwardedToFirebase,
  });

  final String name;
  final Map<String, Object> parameters;
  final DateTime timestamp;
  final bool forwardedToFirebase;

  @override
  List<Object?> get props => [name, parameters, timestamp, forwardedToFirebase];
}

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

@Singleton(as: AnalyticsService)
class FirebaseAnalyticsService implements AnalyticsService {
  FirebaseAnalyticsService({required this._firebaseAvailable});

  final bool _firebaseAvailable;
  final ValueNotifier<List<AnalyticsLogEntry>> _events = ValueNotifier(const []);

  @override
  ValueListenable<List<AnalyticsLogEntry>> get recentEvents => _events;

  Future<void> _record(String name, Map<String, Object> params) async {
    var sentToFirebase = false;
    if (_firebaseAvailable) {
      try {
        await FirebaseAnalytics.instance.logEvent(
          name: name,
          parameters: params,
        );
        sentToFirebase = true;
      } catch (e, st) {
        debugPrint('FirebaseAnalytics fallback ($name): $e\n$st');
      }
    }

    final entry = AnalyticsLogEntry(
      name: name,
      parameters: params,
      timestamp: DateTime.now(),
      forwardedToFirebase: sentToFirebase,
    );
    _events.value = [entry, ..._events.value].take(100).toList(growable: false);
  }

  @override
  Future<void> logViewProduct({
    required int productId,
    required String productName,
    required String category,
    required int price,
  }) {
    return _record('view_product', {
      'product_id': productId,
      'product_name': productName,
      'category': category,
      'price': price,
    });
  }

  @override
  Future<void> logSearchProduct({
    required String query,
    required int resultsCount,
  }) {
    return _record('search_product', {
      'search_term': query,
      'results_count': resultsCount,
    });
  }

  @override
  Future<void> logAddToFavorites({
    required int productId,
    required String productName,
    required bool added,
  }) {
    return _record('add_to_favorites', {
      'product_id': productId,
      'product_name': productName,
      'action': added ? 'add' : 'remove',
    });
  }

  @override
  Future<void> logAddToCart({
    required int productId,
    required String productName,
    required int quantity,
    required int price,
  }) {
    return _record('add_to_cart', {
      'product_id': productId,
      'product_name': productName,
      'quantity': quantity,
      'value': price * quantity,
    });
  }

  @override
  Future<void> logNotificationReceived({
    required String notificationId,
    required String type,
  }) {
    return _record('notification_received', {
      'notification_id': notificationId,
      'notification_type': type,
    });
  }

  @override
  Future<void> logNotificationOpened({
    required String notificationId,
    required String type,
  }) {
    return _record('notification_opened', {
      'notification_id': notificationId,
      'notification_type': type,
    });
  }

  @override
  Future<void> logAuthEvent({
    required bool isLogin,
    required String userId,
  }) {
    return _record(isLogin ? 'login' : 'logout', {
      'user_id': userId,
    });
  }
}
