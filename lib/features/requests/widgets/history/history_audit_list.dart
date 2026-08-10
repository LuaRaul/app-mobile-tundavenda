import 'package:flutter/material.dart';

import '../../../../models/admin_request_history.dart';
import 'audit_tile.dart';

class HistoryAuditList extends StatelessWidget {
  final AdminRequestHistory history;

  const HistoryAuditList({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.audits.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Auditoria', style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: 16),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: history.audits.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                return AuditTile(audit: history.audits[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
