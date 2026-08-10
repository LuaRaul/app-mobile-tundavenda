import 'package:drift/drift.dart';
import 'package:meu_app/db/tables/solicitation_loads.dart';

import '../app_database.dart';

part 'solicitation_load_dao.g.dart';

@DriftAccessor(tables: [SolicitationLoads])
class SolicitationLoadDao extends DatabaseAccessor<AppDatabase>
    with _$SolicitationLoadDaoMixin {
  SolicitationLoadDao(AppDatabase db) : super(db);

  Future<List<SolicitationLoad>> getBySolicitation(int solicitationId) {
    return (select(solicitationLoads)
          ..where((t) => t.solicitationId.equals(solicitationId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<int> insertLoad(SolicitationLoadsCompanion entity) {
    return into(solicitationLoads).insert(entity);
  }

  Future<double> totalLoaded(int solicitationId) async {
    final query = selectOnly(solicitationLoads)
      ..addColumns([solicitationLoads.amount.sum()])
      ..where(solicitationLoads.solicitationId.equals(solicitationId));

    return (await query.getSingle()).read(solicitationLoads.amount.sum()) ?? 0;
  }

  Future<int> deleteLoad(int id) {
    return (delete(solicitationLoads)..where((t) => t.id.equals(id))).go();
  }
}
