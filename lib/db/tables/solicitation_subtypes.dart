import 'package:drift/drift.dart';
import 'package:meu_app/db/tables/solicitation_types.dart';

class SolicitationSubtypes extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get typeId => integer().references(SolicitationTypes, #id)();

  TextColumn get nome => text()();

  BoolColumn get ativo => boolean().withDefault(const Constant(true))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
