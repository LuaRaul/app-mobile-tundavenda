import 'package:flutter/material.dart';

import '../../../models/history_event.dart';
import '../../../db/app_database.dart';

class HistoryEventFormatter {
  final HistoryEvent event;

  const HistoryEventFormatter(this.event);

  IconData get icon {
    switch (event.type) {
      case HistoryEventType.solicitation:
        return Icons.add_circle;

      case HistoryEventType.response:
        return Icons.reply;

      case HistoryEventType.load:
        return Icons.account_balance_wallet;

      case HistoryEventType.share:
        return Icons.share;

      case HistoryEventType.audit:
        return Icons.history;
    }
  }

  Color get color {
    switch (event.type) {
      case HistoryEventType.solicitation:
        return Colors.green;

      case HistoryEventType.response:
        return Colors.blue;

      case HistoryEventType.load:
        return Colors.orange;

      case HistoryEventType.share:
        return Colors.purple;

      case HistoryEventType.audit:
        return Colors.grey;
    }
  }

  String get title {
    switch (event.type) {
      case HistoryEventType.solicitation:
        return 'Solicitação criada';

      case HistoryEventType.response:
        return _responseTitle();

      case HistoryEventType.load:
        return 'Carregamento realizado';

      case HistoryEventType.share:
        return 'Solicitação partilhada';

      case HistoryEventType.audit:
        return 'Auditoria';
    }
  }

  String get subtitle {
    switch (event.type) {
      case HistoryEventType.solicitation:
        final solicitation = event.data as Solicitation;

        return 'Valor solicitado: ${solicitation.valor.toStringAsFixed(2)} Kz';

      case HistoryEventType.response:
        final response = event.data as SolicitationResponse;

        return response.message;

      case HistoryEventType.load:
        final load = event.data as SolicitationLoad;

        return 'Valor carregado: ${load.amount.toStringAsFixed(2)} Kz';

      case HistoryEventType.share:
        final share = event.data as SolicitationShare;

        return 'Canal: ${share.channel}';

      case HistoryEventType.audit:
        final audit = event.data as SolicitationAudit;

        return audit.action;
    }
  }

  String _responseTitle() {
    final response = event.data as SolicitationResponse;

    switch (response.action) {
      case 'approve':
        return 'Solicitação aprovada';

      case 'reject':
        return 'Solicitação rejeitada';

      case 'partial_load':
        return 'Carregamento parcial';

      default:
        return 'Resposta enviada';
    }
  }
}
