import 'package:drift/drift.dart';
import 'package:meu_app/db/tables/solicitation_audits.dart';

import '../app_database.dart';

part 'solicitation_audit_dao.g.dart';

@DriftAccessor(tables: [SolicitationAudits])
class SolicitationAuditDao extends DatabaseAccessor<AppDatabase>
    with _$SolicitationAuditDaoMixin {
  SolicitationAuditDao(AppDatabase db) : super(db);

  Future<List<SolicitationAudit>> getBySolicitation(int solicitationId) {
    return (select(solicitationAudits)
          ..where((t) => t.solicitationId.equals(solicitationId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<int> insertAudit(SolicitationAuditsCompanion entity) {
    return into(solicitationAudits).insert(entity);
  }
}
