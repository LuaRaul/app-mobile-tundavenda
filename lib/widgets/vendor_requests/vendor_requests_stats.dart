import 'package:flutter/material.dart';

class VendorRequestsStats extends StatelessWidget {
  final int pending;
  final int approved;
  final int rejected;

  const VendorRequestsStats({
    super.key,
    required this.pending,
    required this.approved,
    required this.rejected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      child: Row(
        children: [
          Expanded(
            child: _statCard(
              title: 'Pendentes',
              value: pending,
              icon: Icons.schedule_outlined,
              color: const Color(0xFFF59E0B),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _statCard(
              title: 'Aprovadas',
              value: approved,
              icon: Icons.check_circle_outline,
              color: const Color(0xFF10B981),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _statCard(
              title: 'Rejeitadas',
              value: rejected,
              icon: Icons.cancel_outlined,
              color: const Color(0xFFEF4444),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard({
    required String title,
    required int value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: const Color(0xFFE5E7EB)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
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

            child: Icon(icon, color: color, size: 22),
          ),

          const SizedBox(height: 10),

          Text(
            value.toString(),

            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,

            textAlign: TextAlign.center,

            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
