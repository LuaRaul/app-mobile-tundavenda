import 'package:drift/drift.dart';

import '../db/app_database.dart';
import 'database_service.dart';

class ProductVendorService {
  final DatabaseService _databaseService = DatabaseService.instance;

  Future<void> assignProductToVendor({
    required int productId,
    required int vendedorId,
  }) async {
    final dbClient = await _databaseService.database;

    final exists =
        await (dbClient.select(dbClient.productVendors)..where(
              (tbl) =>
                  tbl.productId.equals(productId) &
                  tbl.vendedorId.equals(vendedorId),
            ))
            .getSingleOrNull();

    if (exists != null) {
      return;
    }

    await dbClient
        .into(dbClient.productVendors)
        .insert(
          ProductVendorsCompanion.insert(
            productId: productId,
            vendedorId: vendedorId,
            createdAt: Value(DateTime.now().toIso8601String()),
          ),
        );
  }

  Future<void> removeProductFromVendor({
    required int productId,
    required int vendedorId,
  }) async {
    final dbClient = await _databaseService.database;

    await (dbClient.delete(dbClient.productVendors)..where(
          (tbl) =>
              tbl.productId.equals(productId) &
              tbl.vendedorId.equals(vendedorId),
        ))
        .go();
  }

  Future<List<int>> getVendorProductIds(int vendedorId) async {
    final db = await _databaseService.database;

    final result = await (db.select(
      db.productVendors,
    )..where((tbl) => tbl.vendedorId.equals(vendedorId))).get();

    return result.map((e) => e.productId).toList();
  }

  Future<List<int>> getVendorIdsByProduct(int productId) async {
    final db = await _databaseService.database;

    final result = await (db.select(
      db.productVendors,
    )..where((tbl) => tbl.productId.equals(productId))).get();

    return result.map((e) => e.vendedorId).toList();
  }
}
