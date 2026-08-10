import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../models/admin_request_history.dart';

class HistoryHeader extends StatelessWidget {
  final AdminRequestHistory history;

  const HistoryHeader({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    final solicitation = history.solicitation;

    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Solicitação #${solicitation.id}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),

                _statusChip(solicitation.status),
              ],
            ),

            const SizedBox(height: 20),

            _info('Vendedor', history.vendedor.nome),

            const SizedBox(height: 12),

            _info('Tipo', history.type.nome),

            const SizedBox(height: 12),

            _info('Subtipo', history.subtype.nome),

            const SizedBox(height: 12),

            _info(
              'Criada em',
              DateFormat('dd/MM/yyyy HH:mm').format(solicitation.createdAt),
            ),
          ],
        ),
      ),
    );
  }

  Widget _info(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

        const SizedBox(height: 4),

        Text(value),
      ],
    );
  }

  Widget _statusChip(String status) {
    Color color;

    switch (status) {
      case 'approved':
        color = Colors.green;
        break;

      case 'rejected':
        color = Colors.red;
        break;

      case 'partial_load':
        color = Colors.orange;
        break;

      default:
        color = Colors.blueGrey;
    }

    return Chip(
      backgroundColor: color.withOpacity(.15),

      label: Text(
        status.toUpperCase(),
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
