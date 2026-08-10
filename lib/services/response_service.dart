import 'package:drift/drift.dart';

import 'package:meu_app/core/constants/audit_actions.dart';
import 'package:meu_app/core/enums/response_action.dart';
import 'package:meu_app/core/enums/share_channel.dart';

import 'package:meu_app/db/app_database.dart';

import 'package:meu_app/repositories/solicitation_response_repository.dart';

import 'audit_service.dart';

class ResponseService {
  final SolicitationResponseRepository _repository;
  final AuditService _auditService;

  ResponseService(this._repository, this._auditService);

  //==================================================
  // CONSULTAS
  //==================================================

  Future<SolicitationResponse?> lastResponse(int solicitationId) {
    return _repository.getLastResponse(solicitationId);
  }

  Future<List<SolicitationResponse>> history(int solicitationId) {
    return _repository.getBySolicitation(solicitationId);
  }

  Stream<List<SolicitationResponse>> watchHistory(int solicitationId) {
    return _repository.watchBySolicitation(solicitationId);
  }

  //==================================================
  // CRIAR RESPOSTA
  //==================================================

  Future<int> createResponse({
    required ResponseAction action,
    required int solicitationId,
    required int responderId,
    required String message,
    String? reason,
    double? amount,
  }) async {
    final responseId = await _repository.create(
      SolicitationResponsesCompanion.insert(
        solicitationId: solicitationId,
        responderId: responderId,
        action: action.value,
        message: message,
        reason: Value(reason),
        amount: Value(amount),
      ),
    );

    await _auditService.log(
      solicitationId: solicitationId,
      userId: responderId,
      action: AuditActions.response,
      newData: {'responseId': responseId, 'action': action.value},
    );

    return responseId;
  }

  //==================================================
  // PARTILHA
  //==================================================

  Future<void> markAsShared({
    required int responseId,
    required ShareChannel channel,
  }) async {
    await _repository.markAsShared(
      responseId: responseId,
      channel: channel.value,
    );
  }
}
