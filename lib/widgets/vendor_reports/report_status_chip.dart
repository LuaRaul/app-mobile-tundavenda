import 'package:flutter/material.dart';

import '../../services/report_service.dart';

class ReportStatusChip extends StatelessWidget {
  final int status;

  const ReportStatusChip({super.key, required this.status});

  Color get backgroundColor {
    switch (status) {
      case ReportService.submitted:
        return const Color(0xFFFEF3C7);

      case ReportService.validated:
        return const Color(0xFFDCFCE7);

      case ReportService.rejected:
        return const Color(0xFFFEE2E2);

      default:
        return const Color(0xFFF3F4F6);
    }
  }

  Color get textColor {
    switch (status) {
      case ReportService.submitted:
        return const Color(0xFFD97706);

      case ReportService.validated:
        return const Color(0xFF15803D);

      case ReportService.rejected:
        return const Color(0xFFDC2626);

      default:
        return const Color(0xFF6B7280);
    }
  }

  String get label {
    switch (status) {
      case ReportService.submitted:
        return 'Enviado';

      case ReportService.validated:
        return 'Validado';

      case ReportService.rejected:
        return 'Rejeitado';

      default:
        return 'Rascunho';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
