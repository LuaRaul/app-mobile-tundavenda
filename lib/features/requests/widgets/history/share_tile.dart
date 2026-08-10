import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../db/app_database.dart';

class ShareTile extends StatelessWidget {
  final SolicitationShare share;

  const ShareTile({super.key, required this.share});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purple.withOpacity(.30)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.purple.withOpacity(.15),
            child: const Icon(Icons.share, color: Colors.purple),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Partilha',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                _row('Canal', share.channel),

                if (share.recipient != null &&
                    share.recipient!.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: _row('Destino', share.recipient!),
                  ),

                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: _row('Responsável', '#${share.sharedBy}'),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: _row(
                    'Data',
                    DateFormat('dd/MM/yyyy HH:mm').format(share.createdAt),
                  ),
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
          width: 110,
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
