import 'package:flutter/material.dart';

import '../../services/dashboard_service.dart';

class DashboardStatsCards extends StatefulWidget {
  const DashboardStatsCards({super.key});

  @override
  State<DashboardStatsCards> createState() => _DashboardStatsCardsState();
}

class _DashboardStatsCardsState extends State<DashboardStatsCards> {
  final DashboardService _service = DashboardService();

  DashboardMetrics? metrics;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final result = await _service.getMetrics();

    if (!mounted) return;

    setState(() {
      metrics = result;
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
    if (metrics == null) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(12),

      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildCard(
                  title: "Vendas Hoje",
                  value: "${money(metrics!.vendasHoje)} Kz",
                  icon: Icons.attach_money,
                  iconColor: const Color(0xFF3B82F6),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _buildCard(
                  title: "Relatórios",
                  value: "${metrics!.relatoriosHoje} hoje",
                  icon: Icons.description_outlined,
                  iconColor: const Color(0xFF22C55E),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildCard(
                  title: "Produtos",
                  value: "${metrics!.produtosAtivos} ativos",
                  icon: Icons.inventory_2_outlined,
                  iconColor: const Color(0xFF10B981),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _buildCard(
                  title: "Vendedores",
                  value: metrics!.vendedoresAtivos.toString(),
                  icon: Icons.people_outline,
                  iconColor: const Color(0xFFF59E0B),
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
    required String value,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      height: 92,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(14),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: iconColor.withOpacity(.12),

              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(icon, color: iconColor, size: 22),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  title,

                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
