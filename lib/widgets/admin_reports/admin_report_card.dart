import 'package:flutter/material.dart';

class AdminReportCard extends StatelessWidget {
  final int reportId;

  final String vendedor;

  final String data;

  final double totalVendas;

  final double totalLucro;

  final int totalItens;

  final int status;

  final VoidCallback? onTap;

  const AdminReportCard({
    super.key,
    required this.reportId,
    required this.vendedor,
    required this.data,
    required this.totalVendas,
    required this.totalLucro,
    required this.totalItens,
    required this.status,
    this.onTap,
  });

  String money(num value) {
    final text = value.toStringAsFixed(0);

    final chars = text.split('').reversed.toList();

    final result = <String>[];

    for (int i = 0; i < chars.length; i++) {
      if (i > 0 && i % 3 == 0) {
        result.add(' ');
      }

      result.add(chars[i]);
    }

    return result.reversed.join();
  }

  Color statusColor() {
    switch (status) {
      case 1:
        return const Color(0xFFF59E0B);

      case 2:
        return const Color(0xFF22C55E);

      case 3:
        return const Color(0xFFEF4444);

      default:
        return Colors.grey;
    }
  }

  String statusText() {
    switch (status) {
      case 1:
        return 'PENDENTE';

      case 2:
        return 'VALIDADO';

      case 3:
        return 'REJEITADO';

      default:
        return 'RASCUNHO';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(18),

      child: Container(
        margin: const EdgeInsets.only(bottom: 12),

        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(18),

          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),

        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,

                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB).withOpacity(.10),

                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: const Icon(
                    Icons.description_outlined,

                    color: Color(0xFF2563EB),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        vendedor,

                        style: const TextStyle(
                          fontSize: 16,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        data,

                        style: const TextStyle(
                          color: Colors.grey,

                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: statusColor().withOpacity(.12),

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Text(
                    statusText(),

                    style: TextStyle(
                      color: statusColor(),

                      fontSize: 11,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _InfoItem(
                    label: 'Total Vendas',

                    value: '${money(totalVendas)} Kz',
                  ),
                ),

                Expanded(
                  child: _InfoItem(
                    label: 'Lucro',

                    value: '${money(totalLucro)} Kz',
                  ),
                ),

                Expanded(
                  child: _InfoItem(
                    label: 'Itens',

                    value: totalItens.toString(),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            const Divider(),

            const SizedBox(height: 4),

            Row(
              children: [
                Text(
                  'Relatório #$reportId',

                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),

                const Spacer(),

                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,

                  color: Color(0xFF2563EB),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;

  const _InfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,

          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),

        const SizedBox(height: 4),

        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }
}
