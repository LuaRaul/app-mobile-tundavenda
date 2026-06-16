import 'package:drift/drift.dart';
import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/tables/solicitation_subtypes.dart';

class SolicitationPermissions extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get vendedorId => integer().references(Users, #id)();

  IntColumn get subtypeId => integer().references(SolicitationSubtypes, #id)();

  BoolColumn get permitido => boolean().withDefault(const Constant(true))();
}
