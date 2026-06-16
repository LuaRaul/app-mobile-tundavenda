import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReportHistoryFilter extends StatelessWidget {
  final DateTime? selectedDate;

  final VoidCallback onSelectDate;

  final VoidCallback onClear;

  const ReportHistoryFilter({
    super.key,
    required this.selectedDate,
    required this.onSelectDate,
    required this.onClear,
  });

  String get formattedDate {
    if (selectedDate == null) {
      return 'Selecionar Data';
    }

    return DateFormat('dd/MM/yyyy').format(selectedDate!);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const Text(
          'Data',

          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF6B7280),
          ),
        ),

        const SizedBox(height: 10),

        InkWell(
          onTap: onSelectDate,

          borderRadius: BorderRadius.circular(18),

          child: Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(18),

              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),

            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 18,
                  color: Color(0xFF2563EB),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    formattedDate,

                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const Icon(Icons.keyboard_arrow_down, color: Color(0xFF6B7280)),
              ],
            ),
          ),
        ),

        const SizedBox(height: 14),

        GestureDetector(
          onTap: onClear,

          child: const Text(
            'Mostrar todos os dias',

            style: TextStyle(
              color: Color(0xFF2563EB),

              fontWeight: FontWeight.w600,

              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
