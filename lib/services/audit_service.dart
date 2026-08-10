import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:meu_app/db/app_database.dart';
import 'package:meu_app/repositories/solicitation_audit_repository.dart';

class AuditService {
  final SolicitationAuditRepository _repository;

  AuditService(this._repository);

  Future<void> log({
    required int solicitationId,
    required int userId,
    required String action,
    Map<String, dynamic>? oldData,
    Map<String, dynamic>? newData,
    String? notes,
  }) async {
    await _repository.create(
      SolicitationAuditsCompanion.insert(
        solicitationId: solicitationId,
        userId: userId,
        action: action,
        oldData: Value(oldData == null ? null : jsonEncode(oldData)),
        newData: Value(newData == null ? null : jsonEncode(newData)),
        notes: Value(notes),
      ),
    );
  }
}
