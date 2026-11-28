import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

part 'tables/categories.dart';
part 'tables/products.dart';
part 'tables/cart_entries.dart';
part 'tables/notifications.dart';

@DriftDatabase(tables: [Categories, Products, CartEntries, Notifications])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'iran_shop_hub_v1',
      native: const DriftNativeOptions(shareAcrossIsolates: true),
    );
  }
}
