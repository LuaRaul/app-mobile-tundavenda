import 'package:flutter/material.dart';

import '../../services/dashboard_service.dart';

class DashboardRecentReports extends StatefulWidget {
  const DashboardRecentReports({super.key});

  @override
  State<DashboardRecentReports> createState() => _DashboardRecentReportsState();
}

class _DashboardRecentReportsState extends State<DashboardRecentReports> {
  final DashboardService _service = DashboardService();

  List<DashboardRecentReportItem> reports = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  Future<void> _loadReports() async {
    reports = await _service.getRecentReports();

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  String money(num value) {
    final text = value.toStringAsFixed(0);

    final chars = text.split('').reversed.toList();

    final result = <String>[];

    for (int i = 0; i < chars.length; i++) {
      if (i > 0 && i % 3 == 0) {
        result.add(' ');
      }

      result.add(chars[i]);
    }

    return result.reversed.join();
  }

  String statusText(int status) {
    switch (status) {
      case 0:
        return 'Rascunho';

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

  Color statusColor(int status) {
    switch (status) {
      case 0:
        return Colors.grey;

      case 1:
        return const Color(0xFFF59E0B);

      case 2:
        return const Color(0xFF22C55E);

      case 3:
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (reports.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: Text('Nenhum relatório encontrado')),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(12),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Row(
            children: [
              Icon(
                Icons.description_outlined,
                color: Color(0xFF2563EB),
                size: 20,
              ),

              SizedBox(width: 8),

              Text(
                "Relatórios Recentes",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 16),

          ...reports.map(
            (item) => _reportCard(
              vendedor: item.vendedor.nome,

              data: item.report.dataRelatorio,

              valor: '${money(item.report.totalVendas)} Kz',

              status: statusText(item.report.status),

              statusColor: statusColor(item.report.status),
            ),
          ),
        ],
      ),
    );
  }

  Widget _reportCard({
    required String vendedor,
    required String data,
    required String valor,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 22,

            backgroundColor: const Color(0xFF2563EB).withOpacity(.12),

            child: const Icon(Icons.person, color: Color(0xFF2563EB)),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  vendedor,

                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  data,

                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [
              Text(
                valor,

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 4),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),

                decoration: BoxDecoration(
                  color: statusColor.withOpacity(.12),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  status,

                  style: TextStyle(
                    color: statusColor,

                    fontWeight: FontWeight.w600,

                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
