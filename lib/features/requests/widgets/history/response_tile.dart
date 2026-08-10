import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../db/app_database.dart';

class ResponseTile extends StatelessWidget {
  final SolicitationResponse response;

  const ResponseTile({super.key, required this.response});

  @override
  Widget build(BuildContext context) {
    final color = _color(response.action);
    final icon = _icon(response.action);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color.withOpacity(.20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: color.withOpacity(.12),
              child: Icon(icon, color: color),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _title(response.action),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  if ((response.message ?? '').trim().isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(response.message!),
                  ],

                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      _InfoChip(
                        icon: Icons.schedule,
                        label: DateFormat(
                          'dd/MM/yyyy HH:mm',
                        ).format(response.createdAt),
                      ),

                      if (response.responderId != null)
                        _InfoChip(
                          icon: Icons.person,
                          label: 'Utilizador #${response.responderId}',
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _icon(String action) {
    switch (action) {
      case 'approve':
        return Icons.check_circle;

      case 'reject':
        return Icons.cancel;

      case 'partial_load':
        return Icons.payments;

      default:
        return Icons.reply;
    }
  }

  Color _color(String action) {
    switch (action) {
      case 'approve':
        return Colors.green;

      case 'reject':
        return Colors.red;

      case 'partial_load':
        return Colors.orange;

      default:
        return Colors.blue;
    }
  }

  String _title(String action) {
    switch (action) {
      case 'approve':
        return 'Solicitação aprovada';

      case 'reject':
        return 'Solicitação rejeitada';

      case 'partial_load':
        return 'Carregamento parcial';

      default:
        return 'Resposta';
    }
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 16), const SizedBox(width: 6), Text(label)],
      ),
    );
  }
}
