import 'package:drift/native.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:iran_shop_hub/core/analytics/analytics_service.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/features/notifications/data/repositories/drift_notifications_repository.dart';
import 'package:iran_shop_hub/features/notifications/data/services/push_notification_service.dart';
import 'package:mocktail/mocktail.dart';

class _Analytics extends Mock implements AnalyticsService;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'opening a product push records one read item and emits its route',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final repository = DriftNotificationsRepository(db);
      final analytics = _Analytics();
      when(
        () => analytics.logNotificationOpened(
          notificationId: 'device-test',
          type: 'product',
        ),
      ).thenAnswer((_) async {});
      final service = PushNotificationService(
        repository: repository,
        analytics: analytics,
        firebaseAvailable: false,
      );
      addTearDown(service.dispose);
      final route = service.navigationRoutes.first;
      await service.handleRemoteOpen(
        const RemoteMessage(
          messageId: 'device-test',
          data: {'type': 'product', 'productId': '105', 'title': 'Device test'},
        ),
      );
      expect(await route.timeout(const Duration(seconds: 5)), '/products/105');
      final item = (await repository.watchNotifications().first).single;
      expect(item.id, 'device-test');
      expect(item.isRead, isTrue);
      expect(item.title, 'Device test');
    },
  );
}
