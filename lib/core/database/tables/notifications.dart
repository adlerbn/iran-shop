part of '../app_database.dart';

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
