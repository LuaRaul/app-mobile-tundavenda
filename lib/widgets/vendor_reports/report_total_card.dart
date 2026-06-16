import 'package:flutter/material.dart';

class ReportTotalCard extends StatelessWidget {
  final double totalVendas;

  final double totalLucro;

  final double totalCaixa;

  const ReportTotalCard({
    super.key,
    required this.totalVendas,
    required this.totalLucro,
    required this.totalCaixa,
  });

  Widget buildInfoCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: color.withOpacity(.08),

          borderRadius: BorderRadius.circular(14),
        ),

        child: Column(
          children: [
            Icon(icon, color: color, size: 24),

            const SizedBox(height: 8),

            Text(
              title,

              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),

            const SizedBox(height: 6),

            Text(
              value,

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 16,

                fontWeight: FontWeight.bold,

                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFE5E7EB)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),

            blurRadius: 10,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: [
          const Text(
            'TOTAL DE VENDAS',

            style: TextStyle(
              fontSize: 14,

              fontWeight: FontWeight.w600,

              letterSpacing: 1.2,

              color: Color(0xFF6B7280),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            '${totalVendas.toStringAsFixed(0)} Kz',

            style: const TextStyle(
              fontSize: 34,

              fontWeight: FontWeight.bold,

              color: Color(0xFF2563EB),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              buildInfoCard(
                title: 'Lucro Total',

                value: '${totalLucro.toStringAsFixed(0)} Kz',

                color: const Color(0xFF10B981),

                icon: Icons.trending_up,
              ),

              const SizedBox(width: 12),

              buildInfoCard(
                title: 'Total Caixa',

                value: '${totalCaixa.toStringAsFixed(0)} Kz',

                color: const Color(0xFFF59E0B),

                icon: Icons.account_balance_wallet,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
