import 'package:drift/drift.dart';

class SolicitationTypes extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get nome => text()();

  BoolColumn get ativo => boolean().withDefault(const Constant(true))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
