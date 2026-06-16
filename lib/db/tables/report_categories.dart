import 'package:drift/drift.dart';

class ReportCategories extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get nome => text()();

  TextColumn get icone => text().nullable()();

  TextColumn get cor => text().nullable()();

  IntColumn get ativo => integer().withDefault(const Constant(1))();
}
