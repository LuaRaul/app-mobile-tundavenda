import 'package:flutter/material.dart';

import '../../db/app_database.dart';
import 'report_status_chip.dart';

class ReportHistoryCard extends StatelessWidget {
  final Report report;

  final VoidCallback onTap;
  final Function(String action)? onActionSelected;

  const ReportHistoryCard({
    super.key,
    required this.report,
    required this.onTap,

    this.onActionSelected,
  });

  String formatCurrency(double value) {
    return value
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (match) => '${match[1]}.',
        );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(24),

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
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  width: 56,
                  height: 56,

                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF4FF),

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: const Icon(
                    Icons.description_outlined,

                    color: Color(0xFF2563EB),

                    size: 28,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        'Relatório #${report.id}',

                        maxLines: 1,

                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,

                          color: Color(0xFF111827),
                        ),
                      ),

                      const SizedBox(height: 6),

                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            size: 14,

                            color: Color(0xFF6B7280),
                          ),

                          const SizedBox(width: 4),

                          Text(
                            report.dataRelatorio,

                            style: const TextStyle(
                              color: Color(0xFF6B7280),

                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,

                  children: [
                    ReportStatusChip(status: report.status),

                    const SizedBox(height: 4),

                    PopupMenuButton<String>(
                      onSelected: onActionSelected,

                      color: Colors.white,

                      surfaceTintColor: Colors.white,

                      elevation: 8,

                      icon: const Icon(
                        Icons.more_vert,
                        color: Color(0xFF6B7280),
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),

                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'edit',

                          child: Row(
                            children: [
                              Icon(
                                Icons.edit_outlined,
                                color: Color(0xFF2563EB),
                              ),

                              SizedBox(width: 10),

                              Text('Editar'),
                            ],
                          ),
                        ),

                        const PopupMenuItem(
                          value: 'duplicate',

                          child: Row(
                            children: [
                              Icon(
                                Icons.copy_outlined,
                                color: Color(0xFF7C3AED),
                              ),

                              SizedBox(width: 10),

                              Text('Duplicar'),
                            ],
                          ),
                        ),

                        const PopupMenuDivider(),

                        const PopupMenuItem(
                          value: 'delete',

                          child: Row(
                            children: [
                              Icon(
                                Icons.delete_outline,
                                color: Color(0xFFDC2626),
                              ),

                              SizedBox(width: 10),

                              Text('Eliminar'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),

                borderRadius: BorderRadius.circular(18),
              ),

              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'TOTAL DE VENDAS',

                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,

                            color: Color(0xFF6B7280),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          '${report.totalVendas.toStringAsFixed(0)} Kz',

                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,

                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: 1,
                    height: 60,

                    color: const Color(0xFFE5E7EB),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'TOTAL LUCRO',

                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,

                            color: Color(0xFF6B7280),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          '${report.totalLucro.toStringAsFixed(0)} Kz',

                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,

                            color: Color(0xFF16A34A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            InkWell(
              onTap: onTap,

              borderRadius: BorderRadius.circular(12),

              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),

                child: Row(
                  children: [
                    const Icon(
                      Icons.visibility_outlined,

                      color: Color(0xFF6B7280),
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      'Ver detalhes',

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,

                        color: Color(0xFF6B7280),
                      ),
                    ),

                    const Spacer(),

                    const Icon(Icons.chevron_right, color: Color(0xFF9CA3AF)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
