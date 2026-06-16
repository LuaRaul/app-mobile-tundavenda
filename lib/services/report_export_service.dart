import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../db/app_database.dart';
import 'report_service.dart';

class ReportExportService {
  Future<void> generatePdf({
    required Report report,
    required User? vendedor,
    required List<ReportProductDetail> products,
    required List<ReportEntry> observations,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (_) => [
          pw.Header(level: 0, child: pw.Text('Relatório de Vendas')),

          pw.Text('Vendedor: ${vendedor?.nome ?? ""}'),

          pw.Text('Data: ${report.dataRelatorio}'),

          pw.SizedBox(height: 20),

          pw.Text(
            'Resumo',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),

          pw.Text('Total Vendas: ${report.totalVendas.toStringAsFixed(2)} Kz'),

          pw.Text('Total Lucro: ${report.totalLucro.toStringAsFixed(2)} Kz'),

          pw.Text('Total Caixa: ${report.totalCaixa.toStringAsFixed(2)} Kz'),

          pw.SizedBox(height: 20),

          pw.Text(
            'Produtos',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),

          ...products.map(
            (p) => pw.Text(
              '${p.product.nome} - ${p.reportProduct.quantidadeVendida}',
            ),
          ),

          pw.SizedBox(height: 20),

          pw.Text(
            'Observações',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),

          ...observations.map(
            (o) => pw.Text('${o.descricao ?? ""} - ${o.valor}'),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  Future<void> shareWhatsapp({
    required Report report,
    required User? vendedor,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (_) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Relatório de Vendas'),

              pw.SizedBox(height: 20),

              pw.Text('Vendedor: ${vendedor?.nome ?? ""}'),

              pw.Text('Data: ${report.dataRelatorio}'),

              pw.Text('Total Vendas: ${report.totalVendas}'),

              pw.Text('Total Lucro: ${report.totalLucro}'),
            ],
          );
        },
      ),
    );

    final dir = await getTemporaryDirectory();

    final file = File('${dir.path}/relatorio_${report.id}.pdf');

    await file.writeAsBytes(await pdf.save());

    await Share.shareXFiles([XFile(file.path)], text: 'Relatório de vendas');
  }
}
