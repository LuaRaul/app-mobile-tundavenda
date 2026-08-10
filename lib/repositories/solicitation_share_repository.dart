import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/dao/solicitation_share_dao.dart';

class SolicitationShareRepository {
  final SolicitationShareDao _dao;

  SolicitationShareRepository(this._dao);

  //==========================
  // CONSULTAS
  //==========================

  Future<List<SolicitationShare>> getBySolicitation(int solicitationId) {
    return _dao.getBySolicitation(solicitationId);
  }

  //==========================
  // CRUD
  //==========================

  Future<int> create(SolicitationSharesCompanion share) {
    return _dao.insertShare(share);
  }
}
