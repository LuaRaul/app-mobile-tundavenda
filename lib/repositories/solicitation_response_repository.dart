import 'package:drift/src/dsl/dsl.dart';
import 'package:drift/src/runtime/query_builder/query_builder.dart';
import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/dao/solicitation_response_dao.dart';

class SolicitationResponseRepository {
  final SolicitationResponseDao _dao;

  SolicitationResponseRepository(this._dao);

  //==================================================
  // CONSULTAS
  //==================================================

  Future<List<SolicitationResponse>> getAll() {
    return _dao.getAll();
  }

  Future<SolicitationResponse?> getById(int id) {
    return _dao.getById(id);
  }

  Future<SolicitationResponse?> getLastResponse(int solicitationId) {
    return _dao.getLastResponse(solicitationId);
  }

  Future<List<SolicitationResponse>> getBySolicitation(int solicitationId) {
    return _dao.getBySolicitation(solicitationId);
  }

  //==================================================
  // STREAMS
  //==================================================

  Stream<List<SolicitationResponse>> watchBySolicitation(int solicitationId) {
    return _dao.watchBySolicitation(solicitationId);
  }

  //==================================================
  // CRUD
  //==================================================

  Future<int> create(SolicitationResponsesCompanion response) {
    return _dao.insertResponse(response);
  }

  Future<bool> update(SolicitationResponse response) {
    return _dao.updateResponse(response);
  }

  Future<int> delete(int id) {
    return _dao.deleteResponse(id);
  }

  //==================================================
  // PARTILHA
  //==================================================

  Future<void> markAsShared({
    required int responseId,
    required String channel,
  }) {
    return _dao.markAsShared(responseId: responseId, channel: channel);
  }
}
