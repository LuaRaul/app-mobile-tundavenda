import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReportDateCard extends StatelessWidget {
  final String date;

  const ReportDateCard({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final fullDate = DateFormat(
      "EEEE, d 'de' MMMM 'de' yyyy",
      'pt_PT',
    ).format(now);

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFE5E7EB)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),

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
                  color: const Color(0xFF2563EB).withOpacity(.12),

                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Icon(
                  Icons.calendar_month,

                  color: Color(0xFF2563EB),
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Text(
                  'Data do Relatório',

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

          Text(
            date,

            style: const TextStyle(
              fontSize: 26,

              fontWeight: FontWeight.bold,

              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            fullDate,

            style: const TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
          ),
        ],
      ),
    );
  }
}
