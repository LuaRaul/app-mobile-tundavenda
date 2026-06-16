import 'package:share_plus/share_plus.dart';

import '../../db/app_database.dart';
import '../pdf/report_pdf_service.dart';
import '../report_service.dart';

class ReportShareService {
  final ReportPdfService _pdfService = ReportPdfService();

  Future<void> sharePdf({
    required Report report,
    required User? vendedor,
    required List<ReportProductDetail> products,
    required List<ReportEntry> observations,
    required List<ReportAttachment> attachments,
  }) async {
    final file = await _pdfService.buildPdf(
      report: report,
      vendedor: vendedor,
      products: products,
      observations: observations,
      attachments: attachments,
    );

    await Share.shareXFiles([XFile(file.path)], text: 'Relatório de Vendas');
  }
}
