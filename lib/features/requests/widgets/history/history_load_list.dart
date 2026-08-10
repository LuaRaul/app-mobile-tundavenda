import 'package:flutter/material.dart';

import '../../../../models/admin_request_history.dart';
import 'load_tile.dart';

class HistoryLoadList extends StatelessWidget {
  final AdminRequestHistory history;

  const HistoryLoadList({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.loads.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Carregamentos',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 16),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: history.loads.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                return LoadTile(load: history.loads[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
