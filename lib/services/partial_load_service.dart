import 'package:drift/drift.dart';

import 'package:meu_app/core/constants/app_messages.dart';
import 'package:meu_app/core/constants/audit_actions.dart';

import 'package:meu_app/core/enums/response_action.dart';
import 'package:meu_app/core/enums/solicitation_status.dart';

import 'package:meu_app/db/app_database.dart';

import 'package:meu_app/repositories/solicitation_load_repository.dart';
import 'package:meu_app/repositories/solicitation_repository.dart';

import 'audit_service.dart';
import 'response_service.dart';

class PartialLoadService {
  final AppDatabase _database;

  final SolicitationRepository _solicitationRepository;

  final SolicitationLoadRepository _loadRepository;

  final AuditService _auditService;

  final ResponseService _responseService;

  PartialLoadService(
    this._database,
    this._solicitationRepository,
    this._loadRepository,
    this._auditService,
    this._responseService,
  );

  static const double _tolerance = 0.01;

  Future<int> registerLoad({
    required int solicitationId,
    required int managerId,
    required double amount,
    required String message,
    String? notes,
  }) async {
    return _database.transaction(() async {
      final solicitation = await _solicitationRepository.getById(
        solicitationId,
      );

      if (solicitation == null) {
        throw Exception(AppMessages.solicitationNotFound);
      }

      final totalLoaded = await _loadRepository.totalLoaded(solicitationId);
      final newLoaded = totalLoaded + amount;

      if (newLoaded > solicitation.valor + _tolerance) {
        throw Exception(AppMessages.partialLoadGreaterThanRequested);
      }

      //==================================================
      // HISTÓRICO
      //==================================================

      await _loadRepository.create(
        SolicitationLoadsCompanion.insert(
          solicitationId: solicitationId,
          amount: amount,
          loadedBy: managerId,
          notes: Value(notes),
        ),
      );

      //==================================================
      // TOTAL CARREGADO
      //==================================================

      await _solicitationRepository.updateLoadedAmount(
        solicitationId,
        newLoaded,
      );

      //==================================================
      // ESTADO
      //==================================================

      if ((newLoaded - solicitation.valor).abs() <= _tolerance) {
        await _solicitationRepository.approve(solicitationId, managerId);
      } else {
        await _solicitationRepository.updateStatus(
          solicitationId,
          SolicitationStatus.partial.value,
        );
      }

      //==================================================
      // RESPOSTA OFICIAL
      //==================================================

      final responseId = await _responseService.createResponse(
        action: ResponseAction.partialLoad,
        solicitationId: solicitationId,
        responderId: managerId,
        message: message,
        amount: amount,
      );

      //==================================================
      // AUDITORIA
      //==================================================

      await _auditService.log(
        solicitationId: solicitationId,
        userId: managerId,
        action: AuditActions.partialLoad,
        oldData: {'loadedAmount': totalLoaded},
        newData: {
          'loadedAmount': newLoaded,
          'status': (newLoaded - solicitation.valor).abs() <= _tolerance
              ? SolicitationStatus.approved.value
              : SolicitationStatus.partial.value,
        },
        notes: notes,
      );

      return responseId;
    });
  }
}
