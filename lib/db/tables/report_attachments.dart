import 'package:drift/drift.dart';

class ReportAttachments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get reportId => integer()();

  TextColumn get caminhoFicheiro => text()();

  TextColumn get tipo => text().nullable()();

  TextColumn get createdAt => text().nullable()();
}
