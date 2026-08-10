import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/dao/solicitation_dao.dart';

class SolicitationRepository {
  final SolicitationDao _dao;

  SolicitationRepository(this._dao);

  //==========================
  // CONSULTAS
  //==========================

  Future<List<Solicitation>> getAll() {
    return _dao.getAll();
  }

  Future<Solicitation?> getById(int id) {
    return _dao.getById(id);
  }

  Future<List<Solicitation>> getByVendor(int vendedorId) {
    return _dao.getByVendor(vendedorId);
  }

  Future<List<Solicitation>> getByStatus(String status) {
    return _dao.getByStatus(status);
  }

  //==========================
  // STREAMS
  //==========================

  Stream<List<Solicitation>> watchAll() {
    return _dao.watchAll();
  }

  Stream<Solicitation?> watchById(int id) {
    return _dao.watchById(id);
  }

  Stream<List<Solicitation>> watchByVendor(int vendedorId) {
    return _dao.watchByVendor(vendedorId);
  }

  Stream<List<Solicitation>> watchByStatus(String status) {
    return _dao.watchByStatus(status);
  }

  //==========================
  // CRUD
  //==========================

  Future<int> create(SolicitationsCompanion solicitation) {
    return _dao.insertSolicitation(solicitation);
  }

  Future<bool> update(Solicitation solicitation) {
    return _dao.updateSolicitation(solicitation);
  }

  Future<int> delete(int id) {
    return _dao.deleteSolicitation(id);
  }

  //==========================
  // ESTADOS
  //==========================

  Future<void> updateStatus(int id, String status) {
    return _dao.updateStatus(id, status);
  }

  Future<void> approve(int id, int approvedBy) {
    return _dao.approve(id, approvedBy);
  }

  Future<void> reject(int id, int rejectedBy, String reason) {
    return _dao.reject(id, rejectedBy, reason);
  }

  Future<void> softDelete(int id, int deletedBy) {
    return _dao.softDelete(id, deletedBy);
  }

  //==========================
  // CARREGAMENTO
  //==========================

  Future<void> updateLoadedAmount(int id, double amount) {
    return _dao.updateLoadedAmount(id, amount);
  }
}
