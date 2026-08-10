import 'package:drift/drift.dart';

import 'package:meu_app/core/constants/audit_actions.dart';
import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/repositories/solicitation_message_repository.dart';

import 'audit_service.dart';

class ChatService {
  final SolicitationMessageRepository _messageRepository;
  final AuditService _auditService;

  ChatService(this._messageRepository, this._auditService);

  //==========================
  // LISTAR MENSAGENS
  //==========================

  Future<List<SolicitationMessage>> getMessages(int solicitationId) {
    return _messageRepository.getBySolicitation(solicitationId);
  }

  //==========================
  // ENVIAR MENSAGEM
  //==========================

  Future<void> sendMessage({
    required int solicitationId,
    required int senderId,
    required String message,
    String? attachment,
    String? attachmentType,
  }) async {
    final id = await _messageRepository.create(
      SolicitationMessagesCompanion.insert(
        solicitationId: solicitationId,
        senderId: senderId,
        message: message,
        attachment: Value(attachment),
        attachmentType: Value(attachmentType),
      ),
    );

    await _auditService.log(
      solicitationId: solicitationId,
      userId: senderId,
      action: AuditActions.message,
      newData: {'messageId': id, 'message': message},
    );
  }

  //==========================
  // MARCAR COMO LIDA
  //==========================

  Future<void> markAsRead(int messageId) {
    return _messageRepository.markAsRead(messageId);
  }

  //==========================
  // MENSAGENS NÃO LIDAS
  //==========================

  Future<int> unreadCount(int solicitationId) {
    return _messageRepository.unreadCount(solicitationId);
  }

  //==========================
  // ELIMINAR
  //==========================

  Future<void> deleteMessage(int id) async {
    await _messageRepository.delete(id);
  }
}
