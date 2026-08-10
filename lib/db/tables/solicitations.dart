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

  RealColumn get loadedAmount => real().withDefault(const Constant(0))();

  RealColumn get remainingAmount => real().withDefault(const Constant(0))();

  TextColumn get observacao => text().nullable()();

  TextColumn get status => text().withDefault(const Constant('pending'))();

  TextColumn get notaAdmin => text().nullable()();

  TextColumn get rejectionReason => text().nullable()();

  IntColumn get approvedBy => integer().nullable().references(Users, #id)();

  IntColumn get rejectedBy => integer().nullable().references(Users, #id)();

  IntColumn get deletedBy => integer().nullable().references(Users, #id)();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().nullable()();

  DateTimeColumn get approvedAt => dateTime().nullable()();

  DateTimeColumn get rejectedAt => dateTime().nullable()();

  DateTimeColumn get deletedAt => dateTime().nullable()();
}
