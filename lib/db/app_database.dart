import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_sqflite/drift_sqflite.dart';
import 'package:meu_app/db/tables/product_vendors.dart';
import 'package:meu_app/db/tables/solicitation_permissions.dart';
import 'package:meu_app/db/tables/solicitation_responses.dart';
import 'package:meu_app/db/tables/solicitation_subtypes.dart';
import 'package:meu_app/db/tables/solicitation_types.dart';
import 'package:meu_app/db/tables/solicitations.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables/reports.dart';
import 'tables/report_products.dart';
import 'tables/report_categories.dart';
import 'tables/report_entries.dart';
import 'tables/report_attachments.dart';
import 'tables/report_remainders.dart';
import 'tables/report_status_history.dart';
import 'tables/products.dart';
import 'tables/solicitation_messages.dart';
import 'tables/solicitation_loads.dart';
import 'tables/solicitation_audits.dart';
import 'tables/solicitation_shares.dart';
part 'app_database.g.dart';

class Users extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get nome => text()();

  TextColumn get telefone => text().nullable()();

  TextColumn get email => text().customConstraint('UNIQUE NOT NULL')();

  TextColumn get password => text().nullable()();

  // admin | vendedor
  TextColumn get tipo => text().withDefault(const Constant('admin'))();

  // NULL = gestor
  // ID do gestor = vendedor
  IntColumn get gestorId => integer().nullable()();

  IntColumn get ativo => integer().withDefault(const Constant(1))();

  TextColumn get createdAt => text().nullable()();

  IntColumn get syncStatus => integer().withDefault(const Constant(0))();

  IntColumn get serverId => integer().nullable()();

  TextColumn get updatedAt => text().nullable()();
}

/*class Products extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get nome => text()();
  TextColumn get tipo => text()();
  RealColumn get precoUnitario => real()();
  IntColumn get ativo => integer().withDefault(const Constant(1))();
  IntColumn get syncStatus => integer().withDefault(const Constant(0))();
  TextColumn get updatedAt => text().nullable()();
}*/
/*
class Reports extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get serverId => integer().nullable()();
  IntColumn get vendedorId => integer().nullable()();
  TextColumn get data => text().nullable()();
  RealColumn get dinheiroMao => real().nullable()();
  RealColumn get tpa => real().nullable()();
  RealColumn get totalCaixa => real().nullable()();
  RealColumn get totalVendas => real().nullable()();
  IntColumn get syncStatus => integer().withDefault(const Constant(0))();
  TextColumn get updatedAt => text().nullable()();
}

class ReportItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get reportId => integer().nullable()();
  IntColumn get produtoId => integer().nullable()();
  IntColumn get entrada => integer().withDefault(const Constant(0))();
  IntColumn get resto => integer().withDefault(const Constant(0))();
  IntColumn get saida => integer().withDefault(const Constant(0))();
  RealColumn get valorVendido => real().nullable()();
  RealColumn get lucro => real().nullable()();
  IntColumn get syncStatus => integer().withDefault(const Constant(0))();
  IntColumn get serverId => integer().nullable()();
  TextColumn get updatedAt => text().nullable()();
}*/

@DriftDatabase(
  tables: [
    Users,
    Products,
    Reports,

    ReportProducts,

    ReportCategories,

    ReportEntries,

    ReportAttachments,

    ReportRemainders,

    ReportStatusHistory,
    ProductVendors,
    SolicitationTypes,
    SolicitationSubtypes,
    SolicitationPermissions,
    Solicitations,
    SolicitationMessages,
    SolicitationLoads,
    SolicitationAudits,
    SolicitationShares,
    SolicitationResponses,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Handle migrations from previous versions if needed
        if (from < 2) {
          // Add migration logic here for upgrading to version 2
          // For now, just recreate tables if migrating from v1
        }
      },
    );
  }

  Future<User?> getUserByEmail(String email) {
    return (select(
      users,
    )..where((u) => u.email.equals(email))).getSingleOrNull();
  }

  Future<User?> getUserByEmailAndPassword(String email, String password) {
    return (select(users)..where(
          (u) =>
              u.email.equals(email) &
              u.password.equals(password) &
              u.ativo.equals(1),
        ))
        .getSingleOrNull();
  }

  Future<bool> adminExists() async {
    final user =
        await (select(users)
              ..where((u) => u.tipo.equals('admin'))
              ..limit(1))
            .getSingleOrNull();
    return user != null;
  }

  Future<User?> userById(int id) {
    return (select(users)..where((u) => u.id.equals(id))).getSingleOrNull();
  }

  Future<List<User>> getVendedores() {
    return (select(users)
          ..where((u) => u.tipo.equals('vendedor'))
          ..orderBy([(u) => OrderingTerm(expression: u.nome)]))
        .get();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'meu_app.sqlite'));
    return SqfliteQueryExecutor(path: file.path, logStatements: false);
  });
}
