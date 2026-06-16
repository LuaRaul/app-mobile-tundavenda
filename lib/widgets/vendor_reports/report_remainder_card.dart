import 'package:flutter/material.dart';

class ReportRemainderCard extends StatelessWidget {
  final String? remainderDate;

  final VoidCallback? onLoadRemainder;

  final VoidCallback? onBackToLatest;

  const ReportRemainderCard({
    super.key,
    this.remainderDate,
    this.onLoadRemainder,
    this.onBackToLatest,
  });

  @override
  Widget build(BuildContext context) {
    final hasRemainder = remainderDate != null && remainderDate!.isNotEmpty;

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
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,

                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withOpacity(.12),

                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Icon(Icons.history, color: Color(0xFFF59E0B)),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Text(
                  'Resto de Relatório',

                  style: TextStyle(
                    fontSize: 16,

                    fontWeight: FontWeight.w600,

                    color: Color(0xFF111827),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          if (hasRemainder) ...[
            const Text(
              'Resto de:',

              style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
            ),

            const SizedBox(height: 4),

            Text(
              remainderDate!,

              style: const TextStyle(
                fontSize: 22,

                fontWeight: FontWeight.bold,

                color: Color(0xFF111827),
              ),
            ),

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,

              height: 50,

              child: ElevatedButton.icon(
                onPressed: onLoadRemainder,

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                icon: const Icon(Icons.download, color: Colors.white),

                label: const Text(
                  'Carregar Restos',

                  style: TextStyle(
                    color: Colors.white,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,

              child: TextButton.icon(
                onPressed: onBackToLatest,

                icon: const Icon(Icons.refresh),

                label: const Text('Voltar ao mais recente'),
              ),
            ),
          ] else ...[
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),

                borderRadius: BorderRadius.circular(14),
              ),

              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Color(0xFF6B7280)),

                  SizedBox(width: 10),

                  Expanded(
                    child: Text('Não existem restos pendentes para carregar.'),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
