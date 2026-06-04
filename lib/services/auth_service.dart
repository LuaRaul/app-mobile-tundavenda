import 'package:drift/drift.dart';
import 'package:bcrypt/bcrypt.dart';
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
    final hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
    return await dbClient
        .into(dbClient.users)
        .insert(
          db.UsersCompanion(
            nome: Value(nome),
            telefone: Value(telefone),
            email: Value(email),
            password: Value(hashedPassword),
            tipo: Value(tipo),
            ativo: Value(1),
            createdAt: Value(DateTime.now().toIso8601String()),
          ),
        );
  }

  // LOGIN
  /*Future<Map<String, dynamic>?> login({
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
  }*/
  Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    final dbClient = await _databaseService.database;

    final user = await dbClient.getUserByEmail(email);

    if (user == null) {
      return null;
    }

    final validPassword = BCrypt.checkpw(password, user.password ?? '');

    if (!validPassword) {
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
  /*Future<List<Map<String, dynamic>>> getVendedores() async {
    final dbClient = await _databaseService.database;

    final vendors =
        await (dbClient.select(dbClient.users)
              ..where((u) => u.tipo.equals('vendedor'))
              ..orderBy([(u) => OrderingTerm(expression: u.nome)]))
            .get();

    return vendors.map((vendor) => vendor.toJson()).toList();
  }*/

  Future<List<Map<String, dynamic>>> getVendedores() async {
    final db = await _databaseService.database;
    final currentUser = await getCurrentUser();

    if (currentUser == null) {
      return [];
    }

    final gestorId = currentUser['id'];

    final result =
        await (db.select(db.users)..where(
              (u) => u.tipo.equals('vendedor') & u.gestorId.equals(gestorId),
            ))
            .get();

    return result
        .map(
          (u) => {
            'id': u.id,
            'nome': u.nome,
            'email': u.email,
            'telefone': u.telefone,
            'tipo': u.tipo,
            'gestorId': u.gestorId,
          },
        )
        .toList();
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

  Future<void> deleteUser(int userId) async {
    final currentUser = await getCurrentUser();
    final dbClient = await _databaseService.database;

    if (currentUser == null) {
      throw Exception('Sessão inválida.');
    }

    final gestorId = currentUser['id'];

    await (dbClient.delete(
      dbClient.users,
    )..where((u) => u.id.equals(userId) & u.gestorId.equals(gestorId))).go();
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
    final hashedPassword = BCrypt.hashpw('123456', BCrypt.gensalt());
    await register(
      nome: 'Administrador',
      telefone: '',
      email: 'admin@tundavenda.com',
      password: hashedPassword,
      tipo: 'admin',
    );
  }

  Future<int> createVendor({
    required String nome,
    required String telefone,
    required String email,
    required String password,
    required int gestorId,
  }) async {
    final dbClient = await _databaseService.database;

    final existing = await (dbClient.select(
      dbClient.users,
    )..where((u) => u.email.equals(email))).get();

    if (existing.isNotEmpty) {
      throw Exception('Já existe um utilizador com este email.');
    }
    final hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
    return await dbClient
        .into(dbClient.users)
        .insert(
          db.UsersCompanion(
            nome: Value(nome),
            telefone: Value(telefone),
            email: Value(email),
            password: Value(hashedPassword),

            tipo: const Value('vendedor'),

            gestorId: Value(gestorId),

            ativo: const Value(1),

            createdAt: Value(DateTime.now().toIso8601String()),
          ),
        );
  }

  /*Future<void> updateUser({
    required int userId,
    required String nome,
    required String telefone,
    required String email,
    required String password,
  }) async {
    final dbClient = await _databaseService.database;

    await (dbClient.update(
      dbClient.users,
    )..where((u) => u.id.equals(userId))).write(
      db.UsersCompanion(
        nome: Value(nome),
        telefone: Value(telefone),
        email: Value(email),
      ),
    );
  }*/

  Future<void> updateUser({
    required int userId,
    required String nome,
    required String telefone,
    required String email,
    required String password,
  }) async {
    final dbClient = await _databaseService.database;

    final currentUser = await getCurrentUser();

    if (currentUser == null) {
      throw Exception('Sessão inválida.');
    }

    final gestorId = currentUser['id'];

    final vendedor =
        await (dbClient.select(dbClient.users)
              ..where((u) => u.id.equals(userId) & u.gestorId.equals(gestorId)))
            .getSingleOrNull();

    if (vendedor == null) {
      throw Exception('Vendedor não encontrado.');
    }
    final hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
    await (dbClient.update(
      dbClient.users,
    )..where((u) => u.id.equals(userId))).write(
      db.UsersCompanion(
        nome: Value(nome),
        telefone: Value(telefone),
        email: Value(email),
        password: Value(hashedPassword),
      ),
    );
  }
}
