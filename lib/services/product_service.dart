import 'package:drift/drift.dart';
import '../db/app_database.dart' as db;
import 'database_service.dart';
import 'auth_service.dart';

class ProductService {
  final DatabaseService _databaseService = DatabaseService.instance;

  final AuthService _authService = AuthService();

  Future<int> createProduct({
    required String nome,
    required String tipo,
    required double precoVenda,
  }) async {
    final dbProduto = await _databaseService.database;

    final currentUser = await _authService.getCurrentUser();

    if (currentUser == null) {
      throw Exception('Utilizador não autenticado.');
    }

    return await dbProduto
        .into(dbProduto.products)
        .insert(
          db.ProductsCompanion.insert(
            nome: nome,
            tipo: tipo,
            precoVenda: precoVenda,
            gestorId: currentUser['id'],
          ),
        );
  }

  Future<List<Map<String, dynamic>>> getProducts() async {
    final db = await _databaseService.database;

    final currentUser = await _authService.getCurrentUser();

    if (currentUser == null) {
      return [];
    }

    final products = await (db.select(
      db.products,
    )..where((p) => p.gestorId.equals(currentUser['id']))).get();

    return products
        .map(
          (p) => {
            'id': p.id,
            'nome': p.nome,
            'tipo': p.tipo,
            'precoVenda': p.precoVenda,
            'gestorId': p.gestorId,
          },
        )
        .toList();
  }

  Future<void> updateProduct({
    required int productId,
    required String nome,
    required String tipo,
    required double precoVenda,
  }) async {
    final dbProduto = await _databaseService.database;

    final currentUser = await _authService.getCurrentUser();

    if (currentUser == null) {
      throw Exception('Utilizador não autenticado.');
    }

    await (dbProduto.update(dbProduto.products)..where(
          (p) => p.id.equals(productId) & p.gestorId.equals(currentUser['id']),
        ))
        .write(
          db.ProductsCompanion(
            nome: Value(nome),
            tipo: Value(tipo),
            precoVenda: Value(precoVenda),
          ),
        );
  }

  Future<void> deleteProduct(int productId) async {
    final db = await _databaseService.database;

    final currentUser = await _authService.getCurrentUser();

    if (currentUser == null) {
      throw Exception('Utilizador não autenticado.');
    }

    await (db.delete(db.products)..where(
          (p) => p.id.equals(productId) & p.gestorId.equals(currentUser['id']),
        ))
        .go();
  }

  Future<List<String>> getProductTypes() async {
    final products = await getProducts();

    final tipos = products.map((e) => e['tipo'].toString()).toSet().toList();

    tipos.sort();

    return tipos;
  }

  Future<List<Map<String, dynamic>>> getProductsByVendor(int vendedorId) async {
    final db = await _databaseService.database;

    final assignments = await (db.select(
      db.productVendors,
    )..where((tbl) => tbl.vendedorId.equals(vendedorId))).get();

    if (assignments.isEmpty) {
      return [];
    }

    final ids = assignments.map((e) => e.productId).toList();

    final products = await (db.select(
      db.products,
    )..where((tbl) => tbl.id.isIn(ids))).get();

    return products
        .map(
          (p) => {
            'id': p.id,
            'nome': p.nome,
            'tipo': p.tipo,
            'precoVenda': p.precoVenda,
          },
        )
        .toList();
  }
}
