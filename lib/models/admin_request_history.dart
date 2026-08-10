import 'package:meu_app/db/app_database.dart';

import 'history_event.dart';

class AdminRequestHistory {
  final Solicitation solicitation;

  final User vendedor;

  final SolicitationType type;

  final SolicitationSubtype subtype;

  final List<SolicitationResponse> responses;

  final List<SolicitationLoad> loads;

  final List<SolicitationShare> shares;

  final List<SolicitationAudit> audits;

  final List<HistoryEvent> timeline;

  const AdminRequestHistory({
    required this.solicitation,

    required this.vendedor,

    required this.type,

    required this.subtype,

    required this.responses,

    required this.loads,

    required this.shares,

    required this.audits,

    required this.timeline,
  });
}
