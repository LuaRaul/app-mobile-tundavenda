import 'package:flutter/material.dart';

import '../../db/app_database.dart';

class ReportDetailsObservations extends StatelessWidget {
  final List<ReportEntry> observations;

  const ReportDetailsObservations({super.key, required this.observations});

  String money(double value) {
    return value
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]}.',
        );
  }

  Color getCategoryColor(int categoriaId) {
    switch (categoriaId) {
      case 1:
        return Colors.red;

      case 2:
        return Colors.orange;

      case 3:
        return Colors.blue;

      default:
        return Colors.grey;
    }
  }

  String getCategoryName(int categoriaId) {
    switch (categoriaId) {
      case 1:
        return 'Diferença';

      case 2:
        return 'Despesa';

      case 3:
        return 'Observação';

      default:
        return 'Outro';
    }
  }

  IconData getCategoryIcon(int categoriaId) {
    switch (categoriaId) {
      case 1:
        return Icons.warning_amber;

      case 2:
        return Icons.money_off;

      case 3:
        return Icons.info_outline;

      default:
        return Icons.note_alt_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (observations.isEmpty) {
      return Container(
        width: double.infinity,

        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(24),

          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),

        child: const Center(child: Text('Nenhuma observação registada')),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const Text(
          'Observações',

          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 16),

        ...observations.map((entry) {
          return Container(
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
                      width: 48,
                      height: 48,

                      decoration: BoxDecoration(
                        color: getCategoryColor(
                          entry.categoriaId,
                        ).withValues(alpha: 0.15),

                        borderRadius: BorderRadius.circular(14),
                      ),

                      child: Icon(
                        getCategoryIcon(entry.categoriaId),

                        color: getCategoryColor(entry.categoriaId),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            getCategoryName(entry.categoriaId),

                            style: const TextStyle(
                              fontWeight: FontWeight.bold,

                              fontSize: 16,
                            ),
                          ),

                          if (entry.createdAt != null)
                            Text(
                              entry.createdAt!,

                              style: const TextStyle(
                                color: Color(0xFF6B7280),

                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),

                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: Text(
                        '${money(entry.valor)} Kz',

                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                if (entry.descricao != null &&
                    entry.descricao!.trim().isNotEmpty) ...[
                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),

                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Text(entry.descricao!),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }
}
