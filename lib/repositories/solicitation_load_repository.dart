import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/dao/solicitation_load_dao.dart';

class SolicitationLoadRepository {
  final SolicitationLoadDao _dao;

  SolicitationLoadRepository(this._dao);

  //==========================
  // CONSULTAS
  //==========================

  Future<List<SolicitationLoad>> getBySolicitation(int solicitationId) {
    return _dao.getBySolicitation(solicitationId);
  }

  Future<double> totalLoaded(int solicitationId) {
    return _dao.totalLoaded(solicitationId);
  }

  //==========================
  // CRUD
  //==========================

  Future<int> create(SolicitationLoadsCompanion load) {
    return _dao.insertLoad(load);
  }

  Future<int> delete(int id) {
    return _dao.deleteLoad(id);
  }
}
