import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../db/app_database.dart';

class AuditTile extends StatelessWidget {
  final SolicitationAudit audit;

  const AuditTile({super.key, required this.audit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey.shade200,
            child: const Icon(Icons.history, color: Colors.black54),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  audit.action,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),

                if (audit.notes != null && audit.notes!.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    audit.notes!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],

                const SizedBox(height: 12),

                _row('Utilizador', '#${audit.userId}'),

                const SizedBox(height: 8),

                _row(
                  'Data',
                  DateFormat('dd/MM/yyyy HH:mm').format(audit.createdAt),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        Expanded(child: Text(value)),
      ],
    );
  }
}
