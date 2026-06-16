import 'package:drift/drift.dart';

class ReportStatusHistory extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get reportId => integer()();

  IntColumn get utilizadorId => integer()();

  IntColumn get status => integer()();

  TextColumn get comentario => text().nullable()();

  TextColumn get createdAt => text().nullable()();
}
