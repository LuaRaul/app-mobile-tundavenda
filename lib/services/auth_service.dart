import 'package:drift/drift.dart';

import '../db/app_database.dart' as db;
import 'database_service.dart';
import 'session_service.dart';

class AuthService {
  final DatabaseService _databaseService = DatabaseService.instance;

  // REGISTAR UTILIZADOR
  Future<int> register({
    required String nome,
    required String telefone,
    required String email,
    required String password,
    String tipo = 'admin',
  }) async {
    final dbClient = await _databaseService.database;

    final existing = await (dbClient.select(
      dbClient.users,
    )..where((u) => u.email.equals(email))).get();

    if (existing.isNotEmpty) {
      throw Exception('Já existe um utilizador com este email.');
    }

    return await dbClient
        .into(dbClient.users)
        .insert(
          db.UsersCompanion(
            nome: Value(nome),
            telefone: Value(telefone),
            email: Value(email),
            password: Value(password),
            tipo: Value(tipo),
            ativo: Value(1),
            createdAt: Value(DateTime.now().toIso8601String()),
          ),
        );
  }

  // LOGIN
  Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    final dbClient = await _databaseService.database;

    final user = await dbClient.getUserByEmailAndPassword(email, password);

    if (user == null) {
      return null;
    }

    await SessionService.saveUserId(user.id);

    return user.toJson();
  }

  // LOGOUT
  Future<void> logout() async {
    await SessionService.logout();
  }

  // UTILIZADOR ATUAL
  Future<Map<String, dynamic>?> getCurrentUser() async {
    final userId = await SessionService.getUserId();

    if (userId == null) {
      return null;
    }

    return await getUserById(userId);
  }

  // BUSCAR POR ID
  Future<Map<String, dynamic>?> getUserById(int id) async {
    final dbClient = await _databaseService.database;

    final user = await dbClient.userById(id);

    return user?.toJson();
  }

  // LISTAR UTILIZADORES
  Future<List<Map<String, dynamic>>> getUsers() async {
    final dbClient = await _databaseService.database;

    final users = dbClient.select(dbClient.users)
      ..orderBy([(u) => OrderingTerm(expression: u.nome)]);
    return users.get().then(
      (list) => list.map((user) => user.toJson()).toList(),
    );
  }

  // LISTAR VENDEDORES
  Future<List<Map<String, dynamic>>> getVendedores() async {
    final dbClient = await _databaseService.database;

    final vendors =
        await (dbClient.select(dbClient.users)
              ..where((u) => u.tipo.equals('vendedor'))
              ..orderBy([(u) => OrderingTerm(expression: u.nome)]))
            .get();

    return vendors.map((vendor) => vendor.toJson()).toList();
  }

  // ALTERAR ESTADO
  Future<void> updateStatus({required int userId, required bool ativo}) async {
    final dbClient = await _databaseService.database;

    await (dbClient.update(dbClient.users)..where((u) => u.id.equals(userId)))
        .write(db.UsersCompanion(ativo: Value(ativo ? 1 : 0)));
  }

  // ALTERAR PASSWORD
  Future<void> updatePassword({
    required int userId,
    required String password,
  }) async {
    final dbClient = await _databaseService.database;

    await (dbClient.update(dbClient.users)..where((u) => u.id.equals(userId)))
        .write(db.UsersCompanion(password: Value(password)));
  }

  // ELIMINAR UTILIZADOR
  Future<void> deleteUser(int userId) async {
    final dbClient = await _databaseService.database;

    await (dbClient.delete(
      dbClient.users,
    )..where((u) => u.id.equals(userId))).go();
  }

  // EXISTE ADMIN?
  Future<bool> adminExists() async {
    final dbClient = await _databaseService.database;
    return await dbClient.adminExists();
  }

  // CRIAR ADMIN PADRÃO
  Future<void> createDefaultAdmin() async {
    final exists = await adminExists();

    if (exists) return;

    await register(
      nome: 'Administrador',
      telefone: '',
      email: 'admin@tundavenda.com',
      password: '123456',
      tipo: 'admin',
    );
  }
}
