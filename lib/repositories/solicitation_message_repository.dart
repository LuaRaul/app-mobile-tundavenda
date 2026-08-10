import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/db/dao/solicitation_message_dao.dart';

class SolicitationMessageRepository {
  final SolicitationMessageDao _dao;

  SolicitationMessageRepository(this._dao);

  //==========================
  // CONSULTAS
  //==========================

  Future<List<SolicitationMessage>> getBySolicitation(int solicitationId) {
    return _dao.getBySolicitation(solicitationId);
  }

  Future<int> unreadCount(int solicitationId) {
    return _dao.unreadCount(solicitationId);
  }

  //==========================
  // CRUD
  //==========================

  Future<int> create(SolicitationMessagesCompanion message) {
    return _dao.insertMessage(message);
  }

  Future<bool> update(SolicitationMessage message) {
    return _dao.updateMessage(message);
  }

  Future<int> delete(int id) {
    return _dao.deleteMessage(id);
  }

  //==========================
  // AÇÕES
  //==========================

  Future<void> markAsRead(int id) {
    return _dao.markAsRead(id);
  }
}
