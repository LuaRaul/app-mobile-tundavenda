import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../models/admin_request_history.dart';

class HistorySummary extends StatelessWidget {
  final AdminRequestHistory history;

  const HistorySummary({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    final solicitation = history.solicitation;

    final solicitado = solicitation.valor;

    final carregado = solicitation.loadedAmount;

    final restante = solicitation.remainingAmount;

    final percentagem = solicitado == 0 ? 0.0 : carregado / solicitado;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Resumo Financeiro',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 20),

            _row('Valor Solicitado', solicitado),

            const Divider(),

            _row('Valor Carregado', carregado),

            const Divider(),

            _row('Valor Restante', restante),

            const SizedBox(height: 20),

            LinearProgressIndicator(
              value: percentagem.clamp(0.0, 1.0),
              minHeight: 10,
            ),

            const SizedBox(height: 10),

            Text(
              '${(percentagem * 100).toStringAsFixed(1)}%',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String titulo, double valor) {
    return Row(
      children: [
        Expanded(child: Text(titulo)),

        Text(
          _money(valor),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  String _money(double value) {
    final format = NumberFormat('#,##0.00', 'pt_PT');

    return '${format.format(value)} Kz';
  }
}
