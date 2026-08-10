import 'package:drift/drift.dart';
import 'package:meu_app/db/tables/solicitation_shares.dart';

import '../app_database.dart';

part 'solicitation_share_dao.g.dart';

@DriftAccessor(tables: [SolicitationShares])
class SolicitationShareDao extends DatabaseAccessor<AppDatabase>
    with _$SolicitationShareDaoMixin {
  SolicitationShareDao(AppDatabase db) : super(db);

  Future<List<SolicitationShare>> getBySolicitation(int solicitationId) {
    return (select(solicitationShares)
          ..where((t) => t.solicitationId.equals(solicitationId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<int> insertShare(SolicitationSharesCompanion entity) {
    return into(solicitationShares).insert(entity);
  }
}
