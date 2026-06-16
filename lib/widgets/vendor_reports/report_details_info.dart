import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../db/app_database.dart';

class ReportDetailsInfo extends StatelessWidget {
  final Report report;
  final String vendedorNome;

  const ReportDetailsInfo({
    super.key,
    required this.report,
    required this.vendedorNome,
  });

  Color getStatusColor(int status) {
    switch (status) {
      case 1:
        return Colors.orange;

      case 2:
        return Colors.green;

      case 3:
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  String getStatusText(int status) {
    switch (status) {
      case 1:
        return 'Pendente';

      case 2:
        return 'Validado';

      case 3:
        return 'Rejeitado';

      default:
        return 'Desconhecido';
    }
  }

  String formatDate(String date) {
    try {
      final parsed = DateTime.parse(date);

      return DateFormat('EEEE, d \'de\' MMMM \'de\' y', 'pt_PT').format(parsed);
    } catch (_) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            formatDate(report.dataRelatorio),

            style: const TextStyle(fontSize: 14, color: Color(0xFF64748B)),
          ),

          const SizedBox(height: 12),

          Text(
            vendedorNome,

            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

            decoration: BoxDecoration(
              color: getStatusColor(report.status),

              borderRadius: BorderRadius.circular(20),
            ),

            child: Text(
              getStatusText(report.status),

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
