import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/dao/solicitation_audit_dao.dart';

class SolicitationAuditRepository {
  final SolicitationAuditDao _dao;

  SolicitationAuditRepository(this._dao);

  //==========================
  // CONSULTAS
  //==========================

  Future<List<SolicitationAudit>> getBySolicitation(int solicitationId) {
    return _dao.getBySolicitation(solicitationId);
  }

  //==========================
  // CRUD
  //==========================

  Future<int> create(SolicitationAuditsCompanion audit) {
    return _dao.insertAudit(audit);
  }
}
