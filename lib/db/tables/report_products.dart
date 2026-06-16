import 'package:drift/drift.dart';

class ReportProducts extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get reportId => integer()();

  IntColumn get productId => integer()();

  IntColumn get entrada => integer().withDefault(const Constant(0))();

  IntColumn get resto => integer().withDefault(const Constant(0))();

  IntColumn get saida => integer().withDefault(const Constant(0))();

  IntColumn get quantidadeVendida => integer().withDefault(const Constant(0))();

  RealColumn get precoUnitario => real().withDefault(const Constant(0))();

  RealColumn get lucroUnitario => real().withDefault(const Constant(0))();

  RealColumn get totalVendido => real().withDefault(const Constant(0))();

  RealColumn get totalLucro => real().withDefault(const Constant(0))();

  TextColumn get createdAt => text().nullable()();

  TextColumn get updatedAt => text().nullable()();
}
