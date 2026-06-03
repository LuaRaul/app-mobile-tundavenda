import '../db/app_database.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._();

  DatabaseService._();

  final AppDatabase _database = AppDatabase();

  Future<AppDatabase> get database async => _database;

  Future<void> close() async {
    await _database.close();
  }
}
