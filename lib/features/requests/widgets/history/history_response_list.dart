import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:meu_app/features/requests/widgets/history/response_tile.dart';

import '../../../../models/admin_request_history.dart';
import '../../../../db/app_database.dart';

class HistoryResponseList extends StatelessWidget {
  final AdminRequestHistory history;

  const HistoryResponseList({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.responses.isEmpty) {
      return const SizedBox();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Respostas',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            const SizedBox(height: 16),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: history.responses.length,

              separatorBuilder: (_, __) => const Divider(height: 24),

              itemBuilder: (_, index) {
                final response = history.responses[index];

                return ResponseTile(response: response);
              },
            ),
          ],
        ),
      ),
    );
  }
}
