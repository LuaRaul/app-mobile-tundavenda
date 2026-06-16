import 'package:flutter/material.dart';

import '../../services/dashboard_service.dart';

class DashboardStatistics extends StatefulWidget {
  const DashboardStatistics({super.key});

  @override
  State<DashboardStatistics> createState() => _DashboardStatisticsState();
}

class _DashboardStatisticsState extends State<DashboardStatistics> {
  final DashboardService _service = DashboardService();

  DashboardStatisticsData? statistics;

  @override
  void initState() {
    super.initState();

    loadData();
  }

  Future<void> loadData() async {
    final result = await _service.getStatistics();

    if (!mounted) return;

    setState(() {
      statistics = result;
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

  @override
  Widget build(BuildContext context) {
    if (statistics == null) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Row(
            children: [
              Icon(Icons.bar_chart, color: Color(0xFF2563EB), size: 20),

              SizedBox(width: 8),

              Text(
                "Estatísticas",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _buildCard(
                  title: "Melhor Vendedor",

                  name: statistics!.melhorVendedor,

                  value: '${money(statistics!.totalVendas)} Kz',
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _buildCard(
                  title: "Produto Mais Vendido",

                  name: statistics!.produtoMaisVendido,

                  value: '${statistics!.quantidadeVendida} unidades',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String name,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(14),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),

          const SizedBox(height: 10),

          Text(
            name,

            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),

          const SizedBox(height: 4),

          Text(
            value,

            style: const TextStyle(
              color: Color(0xFF22C55E),

              fontWeight: FontWeight.w600,

              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
