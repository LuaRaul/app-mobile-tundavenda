import 'package:drift/drift.dart';

class Reports extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get gestorId => integer()();

  IntColumn get vendedorId => integer()();

  TextColumn get dataRelatorio => text()();

  IntColumn get status => integer().withDefault(const Constant(0))();

  RealColumn get totalVendas => real().withDefault(const Constant(0))();

  RealColumn get totalLucro => real().withDefault(const Constant(0))();

  RealColumn get totalCaixa => real().withDefault(const Constant(0))();

  RealColumn get dinheiroMao => real().withDefault(const Constant(0))();

  RealColumn get fechoTpa => real().withDefault(const Constant(0))();

  TextColumn get observacoesGerais => text().nullable()();

  IntColumn get validadoPor => integer().nullable()();

  TextColumn get dataValidacao => text().nullable()();

  TextColumn get comentarioValidacao => text().nullable()();

  TextColumn get createdAt => text().nullable()();

  TextColumn get updatedAt => text().nullable()();
}
