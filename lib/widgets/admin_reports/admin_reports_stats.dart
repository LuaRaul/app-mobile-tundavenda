import 'package:flutter/material.dart';

import '../../services/admin_reports_service.dart';

class AdminReportsStats extends StatefulWidget {
  const AdminReportsStats({super.key});

  @override
  State<AdminReportsStats> createState() => _AdminReportsStatsState();
}

class _AdminReportsStatsState extends State<AdminReportsStats> {
  final AdminReportsService _service = AdminReportsService();

  AdminReportsStatsData? stats;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final result = await _service.getDashboardStats();

    if (!mounted) return;

    setState(() {
      stats = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (stats == null) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      child: Row(
        children: [
          Expanded(
            child: _buildCard(
              title: 'Pendentes',
              value: stats!.pendentes.toString(),
              color: const Color(0xFFF59E0B),
              icon: Icons.schedule,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _buildCard(
              title: 'Validados',
              value: stats!.validados.toString(),
              color: const Color(0xFF22C55E),
              icon: Icons.verified,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _buildCard(
              title: 'Hoje',
              value: stats!.hoje.toString(),
              color: const Color(0xFF2563EB),
              icon: Icons.today,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Column(
        children: [
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: color.withOpacity(.12),

              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(icon, color: color),
          ),

          const SizedBox(height: 10),

          Text(
            value,

            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 4),

          Text(
            title,

            textAlign: TextAlign.center,

            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
