import 'package:drift/drift.dart';

class ReportEntries extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get reportId => integer()();

  IntColumn get categoriaId => integer()();

  TextColumn get descricao => text().nullable()();

  RealColumn get valor => real().withDefault(const Constant(0))();

  TextColumn get createdAt => text().nullable()();
}
