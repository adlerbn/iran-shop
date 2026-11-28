import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import 'package:iran_shop_hub/core/database/app_database.dart';
import 'package:iran_shop_hub/features/notifications/domain/entities/app_notification.dart';
import 'package:iran_shop_hub/features/notifications/domain/repositories/notifications_repository.dart';

@LazySingleton(as: NotificationsRepository)
class DriftNotificationsRepository implements NotificationsRepository {
  DriftNotificationsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<AppNotification>> watchNotifications() {
    final query = _db.select(_db.notifications)
      ..orderBy([(n) => OrderingTerm.desc(n.receivedAt)]);

    return query.watch().map(
      (rows) => rows
          .map(
            (row) => AppNotification(
              id: row.id,
              title: row.title,
              body: row.body,
              type: NotificationType.values.firstWhere(
                (t) => t.name == row.type,
                orElse: () => NotificationType.general,
              ),
              receivedAt: row.receivedAt,
              isRead: row.isRead,
              productId: row.productId,
              topicId: row.topicId,
            ),
          )
          .toList(growable: false),
    );
  }

  @override
  Future<void> addNotification(AppNotification notification) async {
    await _db
        .into(_db.notifications)
        .insert(
          NotificationsCompanion.insert(
            id: notification.id,
            title: notification.title,
            body: notification.body,
            type: notification.type.name,
            receivedAt: notification.receivedAt,
            isRead: Value(notification.isRead),
            productId: Value(notification.productId),
            topicId: Value(notification.topicId),
          ),
          mode: InsertMode.insertOrIgnore,
        );
    if (notification.isRead) await markAsRead(notification.id);
  }

  @override
  Future<void> markAsRead(String id) async {
    await (_db.update(_db.notifications)..where((n) => n.id.equals(id))).write(
      const NotificationsCompanion(isRead: Value(true)),
    );
  }

  @override
  Future<void> markAllAsRead() async {
    await _db
        .update(_db.notifications)
        .write(const NotificationsCompanion(isRead: Value(true)));
  }
}
