import 'package:drift/drift.dart';

import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/tables/solicitations.dart';

class SolicitationAudits extends Table {
  /// ID do registo de auditoria
  IntColumn get id => integer().autoIncrement()();

  /// Solicitação relacionada
  IntColumn get solicitationId => integer().references(Solicitations, #id)();

  /// Utilizador que realizou a ação
  IntColumn get userId => integer().references(Users, #id)();

  /// Tipo da ação executada
  ///
  /// create
  /// edit
  /// partial_load
  /// approve
  /// reject
  /// delete
  /// restore
  /// share
  /// message
  TextColumn get action => text()();

  /// Estado anterior da solicitação (JSON)
  TextColumn get oldData => text().nullable()();

  /// Estado após a alteração (JSON)
  TextColumn get newData => text().nullable()();

  /// Observações da ação
  TextColumn get notes => text().nullable()();

  /// Data da auditoria
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
