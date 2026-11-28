import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/features/notifications/data/repositories/drift_notifications_repository.dart';

import 'package:iran_shop_hub/features/notifications/data/services/map_remote_notification.dart';

@pragma('vm:entry-point')
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  await Firebase.initializeApp();
  final db = AppDatabase();
  try {
    await DriftNotificationsRepository(db)
        .addNotification(mapRemoteNotification(message));
  } finally {
    await db.close();
  }
}
