import 'package:meu_app/core/di/service_locator.dart';

import '../db/app_database.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._();

  DatabaseService._();

  final AppDatabase _database = locator<AppDatabase>();

  Future<AppDatabase> get database async => _database;

  Future<void> close() async {
    await _database.close();
  }
}
