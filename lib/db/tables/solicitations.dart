import 'package:drift/drift.dart';
import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/tables/solicitation_subtypes.dart';
import 'package:meu_app/db/tables/solicitation_types.dart';

class Solicitations extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get vendedorId => integer().references(Users, #id)();

  IntColumn get typeId => integer().references(SolicitationTypes, #id)();

  IntColumn get subtypeId => integer().references(SolicitationSubtypes, #id)();

  RealColumn get valor => real()();

  TextColumn get observacao => text().nullable()();

  /// 1 = Pendente
  /// 2 = Aprovado
  /// 3 = Rejeitado
  IntColumn get status => integer().withDefault(const Constant(1))();

  /// Comentário do gestor/admin
  TextColumn get notaAdmin => text().nullable()();

  /// Admin que aprovou/rejeitou
  IntColumn get adminId => integer().nullable()();

  /// Data de criação
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// Última atualização
  DateTimeColumn get updatedAt => dateTime().nullable()();

  /// Quando foi aprovado
  DateTimeColumn get approvedAt => dateTime().nullable()();

  /// Quando foi rejeitado
  DateTimeColumn get rejectedAt => dateTime().nullable()();
}
