import 'package:drift/drift.dart';

import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/tables/solicitations.dart';

class SolicitationShares extends Table {
  /// ID do histórico de partilhaP
  IntColumn get id => integer().autoIncrement()();

  /// Solicitação partilhada
  IntColumn get solicitationId => integer().references(Solicitations, #id)();

  /// Utilizador que efetuou a partilha
  IntColumn get sharedBy => integer().references(Users, #id)();

  /// Canal utilizado
  ///
  /// whatsapp
  /// email
  /// sms
  /// teams
  /// copy
  /// export_pdf
  /// export_excel
  TextColumn get channel => text()();

  /// Destinatário
  ///
  /// Número de telefone
  /// Email
  /// Nome do grupo
  /// etc.
  TextColumn get recipient => text().nullable()();

  /// Observações
  TextColumn get notes => text().nullable()();

  /// Data da partilha
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
