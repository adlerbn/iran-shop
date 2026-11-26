part of '../app_database.dart';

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
