import 'package:flutter/material.dart';

class DashboardStatsCards extends StatelessWidget {
  const DashboardStatsCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),

      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildCard(
                  title: "Vendas Hoje",
                  value: "0 Kz",
                  icon: Icons.attach_money,
                  iconColor: const Color(0xFF3B82F6),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _buildCard(
                  title: "Relatórios",
                  value: "0 hoje",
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
                  value: "86 ativos",
                  icon: Icons.inventory_2_outlined,
                  iconColor: const Color(0xFF10B981),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _buildCard(
                  title: "Vendedores",
                  value: "13",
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
