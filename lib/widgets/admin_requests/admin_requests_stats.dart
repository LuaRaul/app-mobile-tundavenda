import 'package:flutter/material.dart';
import 'package:meu_app/core/di/service_locator.dart';

import '../../services/admin_requests_service.dart';

class AdminRequestsStats extends StatefulWidget {
  const AdminRequestsStats({super.key});

  @override
  State<AdminRequestsStats> createState() => _AdminRequestsStatsState();
}

class _AdminRequestsStatsState extends State<AdminRequestsStats> {
  final AdminRequestsService _service = locator<AdminRequestsService>();
  late Future<AdminRequestStats> _future;

  @override
  void initState() {
    super.initState();

    _future = _service.getDashboardStats();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AdminRequestStats>(
      future: _future,

      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(12),

            child: SizedBox(
              height: 95,

              child: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        final stats = snapshot.data!;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),

          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildCard(
                      title: 'Pendentes',

                      value: stats.pendentes.toString(),

                      icon: Icons.schedule,

                      color: const Color(0xFFF59E0B),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _buildCard(
                      title: 'Aprovadas',

                      value: stats.aprovadas.toString(),

                      icon: Icons.check_circle_outline,

                      color: const Color(0xFF10B981),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildCard(
                      title: 'Rejeitadas',

                      value: stats.rejeitadas.toString(),

                      icon: Icons.cancel_outlined,

                      color: const Color(0xFFEF4444),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _buildCard(
                      title: 'Hoje',

                      value: stats.hoje.toString(),

                      icon: Icons.today_outlined,

                      color: const Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      height: 92,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: color.withOpacity(.12),

              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(icon, color: color, size: 22),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              crossAxisAlignment: CrossAxisAlignment.start,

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
                    fontSize: 18,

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
