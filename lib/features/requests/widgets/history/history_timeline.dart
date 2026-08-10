import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../models/admin_request_history.dart';
import '../../../../models/history_event.dart';

class HistoryTimeline extends StatelessWidget {
  final AdminRequestHistory history;

  const HistoryTimeline({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.timeline.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: Text('Nenhum evento encontrado.')),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Timeline',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            const SizedBox(height: 20),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              itemCount: history.timeline.length,

              separatorBuilder: (_, __) => const Divider(),

              itemBuilder: (_, index) {
                final event = history.timeline[index];

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: _color(event.type),

                      child: Icon(
                        _icon(event.type),
                        size: 18,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            _title(event),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            DateFormat('dd/MM/yyyy HH:mm').format(event.date),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  IconData _icon(HistoryEventType type) {
    switch (type) {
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

  Color _color(HistoryEventType type) {
    switch (type) {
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

  String _title(HistoryEvent event) {
    switch (event.type) {
      case HistoryEventType.solicitation:
        return 'Solicitação criada';

      case HistoryEventType.response:
        return 'Resposta enviada';

      case HistoryEventType.load:
        return 'Carregamento realizado';

      case HistoryEventType.share:
        return 'Solicitação partilhada';

      case HistoryEventType.audit:
        return 'Auditoria';
    }
  }
}
