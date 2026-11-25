import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get iconName => text()();
  IntColumn get colorHex => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@TableIndex(name: 'idx_products_norm_name', columns: {#normalizedName})
@TableIndex(name: 'idx_products_category', columns: {#categoryId})
@TableIndex(name: 'idx_products_price', columns: {#price})
@TableIndex(name: 'idx_products_created', columns: {#createdAt})
@TableIndex(name: 'idx_products_favorite', columns: {#isFavorite})
class Products extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get normalizedName => text()();
  TextColumn get description => text()();
  IntColumn get price => integer()();
  TextColumn get categoryId => text()();
  TextColumn get categoryName => text()();
  IntColumn get stock => integer()();
  IntColumn get imageCount => integer()();
  TextColumn get specsJson => text()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CartEntries extends Table {
  IntColumn get productId => integer()();
  IntColumn get quantity => integer()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {productId};
}

class Notifications extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get type => text()();
  DateTimeColumn get receivedAt => dateTime()();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();
  IntColumn get productId => integer().nullable()();
  TextColumn get topicId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [Categories, Products, CartEntries, Notifications])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'iran_shop_hub_v1',
      native: const DriftNativeOptions(
        
      ),
    );
  }
}
