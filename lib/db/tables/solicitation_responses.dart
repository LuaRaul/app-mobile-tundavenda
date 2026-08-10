import 'package:drift/drift.dart';
import 'package:meu_app/db/app_database.dart';

import 'solicitations.dart';

class SolicitationResponses extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Solicitação relacionada
  IntColumn get solicitationId =>
      integer().references(Solicitations, #id, onDelete: KeyAction.cascade)();

  /// Gestor que respondeu
  IntColumn get responderId => integer().references(Users, #id)();

  /// approve | reject | partial_load
  TextColumn get action => text()();

  /// Resposta oficial enviada ao vendedor
  TextColumn get message => text()();

  /// Motivo (utilizado principalmente na rejeição)
  TextColumn get reason => text().nullable()();

  /// Valor carregado (quando action = partial_load)
  RealColumn get amount => real().nullable()();

  /// Se esta resposta já foi partilhada
  BoolColumn get shared => boolean().withDefault(const Constant(false))();

  /// Data da partilha
  DateTimeColumn get sharedAt => dateTime().nullable()();

  /// Canal utilizado
  TextColumn get shareChannel => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
