import 'package:drift/drift.dart';

class ReportRemainders extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get reportId => integer()();

  IntColumn get origemReportId => integer()();

  TextColumn get createdAt => text().nullable()();
}
