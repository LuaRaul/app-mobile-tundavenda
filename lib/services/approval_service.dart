import 'package:drift/drift.dart';

import 'package:meu_app/core/constants/app_messages.dart';
import 'package:meu_app/core/constants/audit_actions.dart';
import 'package:meu_app/core/enums/response_action.dart';

import 'package:meu_app/core/enums/solicitation_status.dart';

import 'package:meu_app/db/app_database.dart';

import 'package:meu_app/repositories/solicitation_repository.dart';

import 'audit_service.dart';
import 'response_service.dart';

class ApprovalService {
  final AppDatabase _database;

  final SolicitationRepository _repository;

  final AuditService _auditService;

  final ResponseService _responseService;

  ApprovalService(
    this._database,
    this._repository,
    this._auditService,
    this._responseService,
  );

  //==================================================
  // APROVAR
  //==================================================

  Future<int> approve({
    required int solicitationId,
    required int managerId,
    required String message,
  }) {
    return _database.transaction(() async {
      final solicitation = await _repository.getById(solicitationId);

      if (solicitation == null) {
        throw Exception(AppMessages.solicitationNotFound);
      }

      final status = SolicitationStatus.fromValue(solicitation.status);

      if (status.isApproved) {
        throw Exception(AppMessages.solicitationAlreadyApproved);
      }

      if (status.isDeleted) {
        throw Exception(AppMessages.solicitationDeleted);
      }

      await _repository.approve(solicitationId, managerId);

      final responseId = await _responseService.createResponse(
        action: ResponseAction.approve,
        solicitationId: solicitationId,
        responderId: managerId,
        message: message,
      );

      await _auditService.log(
        solicitationId: solicitationId,
        userId: managerId,
        action: AuditActions.approve,
        oldData: {'status': solicitation.status},
        newData: {'status': SolicitationStatus.approved.value},
      );

      return responseId;
    });
  }

  //==================================================
  // REJEITAR
  //==================================================

  Future<int> reject({
    required int solicitationId,
    required int managerId,
    required String message,
    required String reason,
  }) {
    return _database.transaction(() async {
      final solicitation = await _repository.getById(solicitationId);

      if (solicitation == null) {
        throw Exception(AppMessages.solicitationNotFound);
      }

      if (reason.trim().isEmpty) {
        throw Exception(AppMessages.rejectionReasonRequired);
      }

      final status = SolicitationStatus.fromValue(solicitation.status);

      if (status.isRejected) {
        throw Exception(AppMessages.solicitationAlreadyRejected);
      }

      if (status.isDeleted) {
        throw Exception(AppMessages.solicitationDeleted);
      }

      await _repository.reject(solicitationId, managerId, reason);

      final responseId = await _responseService.createResponse(
        action: ResponseAction.reject,
        solicitationId: solicitationId,
        responderId: managerId,
        message: message,
        reason: reason,
      );

      await _auditService.log(
        solicitationId: solicitationId,
        userId: managerId,
        action: AuditActions.reject,
        oldData: {'status': solicitation.status},
        newData: {
          'status': SolicitationStatus.rejected.value,
          'reason': reason,
        },
      );

      return responseId;
    });
  }
}
