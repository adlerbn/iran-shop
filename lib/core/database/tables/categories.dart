part of '../app_database.dart';

class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get iconName => text()();
  IntColumn get colorHex => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
