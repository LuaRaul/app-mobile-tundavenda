import 'package:drift/drift.dart';

import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/tables/solicitations.dart';

class SolicitationMessages extends Table {
  /// ID da mensagem
  IntColumn get id => integer().autoIncrement()();

  /// Solicitação à qual pertence
  IntColumn get solicitationId => integer().references(Solicitations, #id)();

  /// Utilizador que enviou
  IntColumn get senderId => integer().references(Users, #id)();

  /// Conteúdo da mensagem
  TextColumn get message => text()();

  /// Caminho do anexo (opcional)
  TextColumn get attachment => text().nullable()();

  /// image | pdf | audio | file
  TextColumn get attachmentType => text().nullable()();

  /// Indica se a mensagem foi lida
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();

  /// Data de envio
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
