part of '../app_database.dart';

class CartEntries extends Table {
  IntColumn get productId => integer()();
  IntColumn get quantity => integer()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {productId};
}
