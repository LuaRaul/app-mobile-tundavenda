import 'package:drift/drift.dart';

class Products extends Table {
  IntColumn get id => integer().autoIncrement()();

  // Nome do produto
  TextColumn get nome => text()();

  // Tipo/Categoria
  TextColumn get tipo => text()();

  // Preço de vendas
  RealColumn get precoVenda => real()();

  // Gestor proprietário
  IntColumn get gestorId => integer()();

  // Produto activo/inactivo
  IntColumn get ativo => integer().withDefault(const Constant(1))();

  // Sincronização futura
  IntColumn get syncStatus => integer().withDefault(const Constant(0))();

  IntColumn get serverId => integer().nullable()();

  // Datas
  TextColumn get createdAt => text().nullable()();

  TextColumn get updatedAt => text().nullable()();
}
