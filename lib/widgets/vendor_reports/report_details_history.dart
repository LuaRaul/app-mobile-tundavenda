import 'package:flutter/material.dart';

import '../../db/app_database.dart';

class ReportDetailsHistory extends StatelessWidget {
  final List<ReportStatusHistoryData> history;

  const ReportDetailsHistory({super.key, required this.history});

  Color getStatusColor(int status) {
    switch (status) {
      case 1:
        return Colors.orange;

      case 2:
        return Colors.green;

      case 3:
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  String getStatusText(int status) {
    switch (status) {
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

  IconData getStatusIcon(int status) {
    switch (status) {
      case 1:
        return Icons.schedule;

      case 2:
        return Icons.check_circle;

      case 3:
        return Icons.cancel;

      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) {
      return Container(
        width: double.infinity,

        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(24),

          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),

        child: const Center(child: Text('Nenhum histórico disponível')),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const Text(
          'Histórico',

          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 16),

        ...history.asMap().entries.map((entry) {
          final index = entry.key;

          final item = entry.value;

          final isLast = index == history.length - 1;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Column(
                children: [
                  Container(
                    width: 42,
                    height: 42,

                    decoration: BoxDecoration(
                      color: getStatusColor(item.status),

                      shape: BoxShape.circle,
                    ),

                    child: Icon(
                      getStatusIcon(item.status),

                      color: Colors.white,
                    ),
                  ),

                  if (!isLast)
                    Container(
                      width: 2,

                      height: 80,

                      color: const Color(0xFFE5E7EB),
                    ),
                ],
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),

                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(24),

                    border: Border.all(color: const Color(0xFFE5E7EB)),

                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x08000000),

                        blurRadius: 10,

                        offset: Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,

                              vertical: 6,
                            ),

                            decoration: BoxDecoration(
                              color: getStatusColor(item.status),

                              borderRadius: BorderRadius.circular(20),
                            ),

                            child: Text(
                              getStatusText(item.status),

                              style: const TextStyle(
                                color: Colors.white,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const Spacer(),

                          Text(
                            item.createdAt ?? '',

                            style: const TextStyle(
                              color: Color(0xFF6B7280),

                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),

                      if (item.comentario != null &&
                          item.comentario!.trim().isNotEmpty) ...[
                        const SizedBox(height: 14),

                        Container(
                          width: double.infinity,

                          padding: const EdgeInsets.all(14),

                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),

                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: Text(item.comentario!),
                        ),
                      ],

                      const SizedBox(height: 12),

                      Text(
                        'Utilizador #${item.utilizadorId}',

                        style: const TextStyle(
                          color: Color(0xFF6B7280),

                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }
}
