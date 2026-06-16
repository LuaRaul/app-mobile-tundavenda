import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../db/app_database.dart';
import '../report_service.dart';

class ReportPdfService {
  String reportStatus(int status) {
    switch (status) {
      case 0:
        return 'Rascunho';

      case 1:
        return 'Submetido';

      case 2:
        return 'Validado';

      case 3:
        return 'Rejeitado';

      default:
        return 'Desconhecido';
    }
  }

  Future<File> buildPdf({
    required Report report,
    required User? vendedor,
    required List<ReportProductDetail> products,
    required List<ReportEntry> observations,
    required List<ReportAttachment> attachments,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,

        footer: (context) {
          return pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Gerado automaticamente pelo sistema TundaVenda',
                style: const pw.TextStyle(fontSize: 8),
              ),

              pw.Text(
                'Página ${context.pageNumber}/${context.pagesCount}',
                style: const pw.TextStyle(fontSize: 8),
              ),
            ],
          );
        },

        build: (context) => [
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(20),

            decoration: const pw.BoxDecoration(color: PdfColors.blue),

            child: pw.Column(
              children: [
                pw.Text(
                  'RELATÓRIO DE VENDAS',
                  style: pw.TextStyle(
                    color: PdfColors.white,
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 24,
                  ),
                ),

                pw.SizedBox(height: 8),

                pw.Text(
                  'TundaVenda',
                  style: const pw.TextStyle(color: PdfColors.white),
                ),
              ],
            ),
          ),

          pw.SizedBox(height: 20),

          pw.Text('Data: ${report.dataRelatorio}'),

          pw.Text('Vendedor: ${vendedor?.nome ?? ''}'),

          pw.Text('Estado: ${reportStatus(report.status)}'),

          pw.Divider(),

          pw.SizedBox(height: 10),

          pw.Text(
            '1. Vendas de Recargas e Serviços',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 18),
          ),

          pw.SizedBox(height: 10),

          pw.Table(
            border: null,

            children: [
              // HEADER
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: PdfColors.blue),

                children: [
                  headerCell('Item'),

                  headerCell('Entrada'),

                  headerCell('Saída'),

                  headerCell('Resto'),

                  headerCell('Valor'),

                  headerCell('Lucro'),
                ],
              ),

              ...products.asMap().entries.map((entry) {
                final index = entry.key;

                final item = entry.value;

                final product = item.product;

                final reportProduct = item.reportProduct;

                if (product == null || reportProduct == null) {
                  return pw.TableRow(children: []);
                }

                return pw.TableRow(
                  decoration: pw.BoxDecoration(
                    color: index.isEven ? PdfColors.grey200 : PdfColors.white,
                  ),

                  children: [
                    cell(product.nome),

                    cell(money(reportProduct.entrada)),

                    cell(money(reportProduct.saida)),

                    cell(money(reportProduct.resto)),

                    cell('${money(reportProduct.totalVendido)}'),

                    cell(
                      reportProduct.totalLucro > 0
                          ? '${money(reportProduct.totalLucro)}'
                          : '-',
                    ),
                  ],
                );
              }),
            ],
          ),

          pw.SizedBox(height: 25),

          pw.Text(
            '2. Caixa do Dia',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 18),
          ),

          pw.SizedBox(height: 30),

          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Dinheiro em mão:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Text('${money(report.dinheiroMao)} Kz'),
            ],
          ),

          pw.SizedBox(height: 25),

          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Fecho TPA:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Text('${money(report.fechoTpa)} Kz'),
            ],
          ),

          pw.SizedBox(height: 25),

          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Total do Caixa:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Text('${money(report.totalCaixa)} Kz'),
            ],
          ),
          pw.SizedBox(height: 25),

          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'TOTAL DE VENDAS:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Text('${money(report.totalVendas)} Kz'),
            ],
          ),
          pw.SizedBox(height: 25),

          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'LUCRO TOTAL:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Text('${money(report.totalLucro)} Kz'),
            ],
          ),
          if (observations.isNotEmpty) ...[
            pw.SizedBox(height: 25),

            pw.Text(
              '3. Observações',
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 18),
            ),

            pw.SizedBox(height: 10),

            ...observations.map(
              (obs) => pw.Bullet(text: '${obs.descricao ?? ''}'),
            ),
          ],

          pw.SizedBox(height: 25),

          /*pw.Container(
            width: double.infinity,

            margin: const pw.EdgeInsets.only(top: 40),

            padding: const pw.EdgeInsets.symmetric(vertical: 20),

            decoration: pw.BoxDecoration(
              color: PdfColors.blue,

              borderRadius: pw.BorderRadius.circular(12),
            ),

            child: pw.Column(
              children: [
                pw.Text(
                  'TOTAL DE VENDAS',

                  style: const pw.TextStyle(
                    color: PdfColors.white,
                    fontSize: 14,
                  ),
                ),

                pw.SizedBox(height: 8),

                pw.Text(
                  '${money(report.totalVendas)} Kz',

                  style: pw.TextStyle(
                    color: PdfColors.white,

                    fontWeight: pw.FontWeight.bold,

                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ),*/
        ],
      ),
    );

    final dir = await getTemporaryDirectory();

    final file = File('${dir.path}/relatorio_${report.id}.pdf');

    await file.writeAsBytes(await pdf.save());

    return file;
  }

  pw.Widget headerCell(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),

      child: pw.Text(
        text,

        style: pw.TextStyle(
          color: PdfColors.white,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  pw.Widget cell(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),

      child: pw.Text(text),
    );
  }

  Future<void> generatePdf({
    required Report report,
    required User? vendedor,
    required List<ReportProductDetail> products,
    required List<ReportEntry> observations,
    required List<ReportAttachment> attachments,
  }) async {
    final file = await buildPdf(
      report: report,
      vendedor: vendedor,
      products: products,
      observations: observations,
      attachments: attachments,
    );

    await Printing.layoutPdf(onLayout: (_) async => file.readAsBytes());
  }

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
}
