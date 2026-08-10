import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../db/app_database.dart';

class LoadTile extends StatelessWidget {
  final SolicitationLoad load;

  const LoadTile({super.key, required this.load});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.withOpacity(.30)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.orange.withOpacity(.15),
            child: const Icon(
              Icons.account_balance_wallet,
              color: Colors.orange,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Carregamento',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                _row(
                  'Valor',
                  '${NumberFormat("#,##0.00", "pt_PT").format(load.amount)} Kz',
                ),

                if (load.notes != null && load.notes!.trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: _row('Observações', load.notes!),
                  ),

                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: _row('Responsável', '#${load.loadedBy}'),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: _row(
                    'Data',
                    DateFormat('dd/MM/yyyy HH:mm').format(load.createdAt),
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
