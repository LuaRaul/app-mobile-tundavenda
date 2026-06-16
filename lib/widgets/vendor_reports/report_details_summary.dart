import 'package:flutter/material.dart';

import '../../db/app_database.dart';

class ReportDetailsSummary extends StatelessWidget {
  final Report report;

  const ReportDetailsSummary({super.key, required this.report});

  String money(double value) {
    return value.toStringAsFixed(0);
  }

  Widget buildCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(title, style: const TextStyle(color: Color(0xFF6B7280))),

          const SizedBox(height: 8),

          Text(
            value,

            style: TextStyle(
              color: color,

              fontSize: 20,

              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildMainCard(),

        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: _buildMiniCard(
                title: 'Lucro',
                value: '${report.totalLucro.toStringAsFixed(0)} Kz',
                icon: Icons.trending_up,
                color: const Color(0xFF16A34A),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _buildMiniCard(
                title: 'Caixa',
                value: '${report.totalCaixa.toStringAsFixed(0)} Kz',
                icon: Icons.account_balance_wallet_outlined,
                color: const Color(0xFFF59E0B),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _buildMiniCard(
                title: 'Dinheiro',
                value: '${report.dinheiroMao.toStringAsFixed(0)} Kz',
                icon: Icons.payments_outlined,
                color: const Color(0xFF2563EB),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _buildMiniCard(
                title: 'TPA',
                value: '${report.fechoTpa.toStringAsFixed(0)} Kz',
                icon: Icons.point_of_sale_outlined,
                color: const Color(0xFF7C3AED),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMiniCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Column(
        children: [
          Icon(icon, color: color, size: 24),

          const SizedBox(height: 10),

          Text(
            title,

            style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13),
          ),

          const SizedBox(height: 8),

          Text(
            value,

            textAlign: TextAlign.center,

            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
        ),

        borderRadius: BorderRadius.circular(24),
      ),

      child: Column(
        children: [
          const Text(
            'TOTAL DE VENDAS',

            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            '${report.totalVendas.toStringAsFixed(0)} Kz',

            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
