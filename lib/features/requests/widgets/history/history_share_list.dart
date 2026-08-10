import 'package:flutter/material.dart';

import '../../../../models/admin_request_history.dart';
import 'share_tile.dart';

class HistoryShareList extends StatelessWidget {
  final AdminRequestHistory history;

  const HistoryShareList({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.shares.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Partilhas', style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: 16),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: history.shares.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                return ShareTile(share: history.shares[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
