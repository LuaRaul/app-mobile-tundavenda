import 'package:flutter/material.dart';

class DashboardRecentReports extends StatelessWidget {
  const DashboardRecentReports({super.key});

  @override
  Widget build(BuildContext context) {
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

          _reportCard(
            vendedor: "Julio Antonio",
            data: "03/06/2026",
            valor: "0 Kz",
            status: "Pendente",
            statusColor: const Color(0xFFF59E0B),
          ),

          _reportCard(
            vendedor: "Manuel Pedro",
            data: "02/06/2026",
            valor: "125.400 Kz",
            status: "Concluído",
            statusColor: const Color(0xFF22C55E),
          ),

          _reportCard(
            vendedor: "Carlos Miguel",
            data: "02/06/2026",
            valor: "89.000 Kz",
            status: "Concluído",
            statusColor: const Color(0xFF22C55E),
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

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.02), blurRadius: 8),
        ],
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
