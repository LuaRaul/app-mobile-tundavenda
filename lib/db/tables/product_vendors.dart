import 'package:drift/drift.dart';

class ProductVendors extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get productId => integer()();

  IntColumn get vendedorId => integer()();

  TextColumn get createdAt => text().nullable()();
}
