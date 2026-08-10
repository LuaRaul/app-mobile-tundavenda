import 'package:drift/drift.dart';

import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/tables/solicitations.dart';

class SolicitationLoads extends Table {
  /// ID do carregamento
  IntColumn get id => integer().autoIncrement()();

  /// Solicitação relacionada
  IntColumn get solicitationId => integer().references(Solicitations, #id)();

  /// Valor carregado nesta operação
  RealColumn get amount => real()();

  /// Observação do gestor
  TextColumn get notes => text().nullable()();

  /// Gestor que efetuou o carregamento
  IntColumn get loadedBy => integer().references(Users, #id)();

  /// Data do carregamento
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
