import 'package:meu_app/db/app_database.dart';

import '../models/admin_request_history.dart';
import '../models/history_event.dart';

import '../repositories/solicitation_repository.dart';
import '../repositories/solicitation_response_repository.dart';
import '../repositories/solicitation_load_repository.dart';
import '../repositories/solicitation_share_repository.dart';
import '../repositories/solicitation_audit_repository.dart';

class AdminRequestHistoryService {
  final AppDatabase _database;

  final SolicitationRepository _solicitationRepository;

  final SolicitationResponseRepository _responseRepository;

  final SolicitationLoadRepository _loadRepository;

  final SolicitationShareRepository _shareRepository;

  final SolicitationAuditRepository _auditRepository;

  AdminRequestHistoryService({
    required AppDatabase database,
    required SolicitationRepository solicitationRepository,
    required SolicitationResponseRepository responseRepository,
    required SolicitationLoadRepository loadRepository,
    required SolicitationShareRepository shareRepository,
    required SolicitationAuditRepository auditRepository,
  }) : _database = database,
       _solicitationRepository = solicitationRepository,
       _responseRepository = responseRepository,
       _loadRepository = loadRepository,
       _shareRepository = shareRepository,
       _auditRepository = auditRepository;

  Future<AdminRequestHistory> load(int solicitationId) async {
    final solicitation = await _solicitationRepository.getById(solicitationId);

    if (solicitation == null) {
      throw Exception('Solicitação não encontrada.');
    }

    final vendedor = await _database.userById(solicitation.vendedorId);
    final type = await (_database.select(
      _database.solicitationTypes,
    )..where((t) => t.id.equals(solicitation.typeId))).getSingle();

    final subtype = await (_database.select(
      _database.solicitationSubtypes,
    )..where((t) => t.id.equals(solicitation.subtypeId))).getSingle();
    if (vendedor == null) {
      throw Exception('Vendedor não encontrado.');
    }

    final responses = await _responseRepository.getBySolicitation(
      solicitationId,
    );

    final loads = await _loadRepository.getBySolicitation(solicitationId);

    final shares = await _shareRepository.getBySolicitation(solicitationId);

    final audits = await _auditRepository.getBySolicitation(solicitationId);

    final timeline = _buildTimeline(
      solicitation,
      responses,
      loads,
      shares,
      audits,
    );

    return AdminRequestHistory(
      solicitation: solicitation,

      vendedor: vendedor,

      type: type,

      subtype: subtype,

      responses: responses,

      loads: loads,

      shares: shares,

      audits: audits,

      timeline: timeline,
    );
  }

  Future<AdminRequestHistory> refresh(int solicitationId) {
    return load(solicitationId);
  }

  List<HistoryEvent> _buildTimeline(
    Solicitation solicitation,
    List<SolicitationResponse> responses,
    List<SolicitationLoad> loads,
    List<SolicitationShare> shares,
    List<SolicitationAudit> audits,
  ) {
    final events = <HistoryEvent>[
      HistoryEvent(
        date: solicitation.createdAt,
        type: HistoryEventType.solicitation,
        data: solicitation,
      ),
    ];

    for (final response in responses) {
      events.add(
        HistoryEvent(
          date: response.createdAt,
          type: HistoryEventType.response,
          data: response,
        ),
      );
    }

    for (final load in loads) {
      events.add(
        HistoryEvent(
          date: load.createdAt,
          type: HistoryEventType.load,
          data: load,
        ),
      );
    }

    for (final share in shares) {
      events.add(
        HistoryEvent(
          date: share.createdAt,
          type: HistoryEventType.share,
          data: share,
        ),
      );
    }

    for (final audit in audits) {
      events.add(
        HistoryEvent(
          date: audit.createdAt,
          type: HistoryEventType.audit,
          data: audit,
        ),
      );
    }

    events.sort((a, b) => b.date.compareTo(a.date));

    return events;
  }
}
