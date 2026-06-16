import 'package:flutter/material.dart';

import '../../db/app_database.dart';
import '../../services/pdf/report_pdf_service.dart' show ReportPdfService;
import '../../services/report_service.dart';

import '../../services/share/report_share_service.dart' show ReportShareService;
import '../../widgets/vendor_reports/report_details_header.dart';
import '../../widgets/vendor_reports/report_details_summary.dart';
import '../../widgets/vendor_reports/report_details_products.dart';
import '../../widgets/vendor_reports/report_details_observations.dart';
import '../../widgets/vendor_reports/report_details_attachments.dart';
import '../../widgets/vendor_reports/report_details_history.dart';
import '../../widgets/vendor_reports/report_details_info.dart';
import '../../widgets/vendor_reports/report_details_actions.dart';
import '../../widgets/vendor_dashboard/vendor_bottom_navigation.dart';
import '../vendor_dashboard/vendor_main_screen.dart';
import '../../services/report_export_service.dart';

class ReportDetailsScreen extends StatefulWidget {
  final int reportId;

  const ReportDetailsScreen({super.key, required this.reportId});

  @override
  State<ReportDetailsScreen> createState() => _ReportDetailsScreenState();
}

class _ReportDetailsScreenState extends State<ReportDetailsScreen> {
  final ReportService _reportService = ReportService();
  final ReportPdfService _pdfService = ReportPdfService();

  final ReportShareService _shareService = ReportShareService();
  bool isLoading = true;

  Report? report;
  User? vendedor;
  List<ReportProductDetail> products = [];

  List<ReportEntry> observations = [];

  List<ReportAttachment> attachments = [];

  List<ReportStatusHistoryData> history = [];

  @override
  void initState() {
    super.initState();

    loadDetails();
  }

  Future<void> loadDetails() async {
    try {
      report = await _reportService.getReportById(widget.reportId);
      if (report != null) {
        vendedor = await _reportService.getReportVendor(report!.vendedorId);
      }
      products = await _reportService.getReportProductDetails(widget.reportId);
      observations = await _reportService.getObservations(widget.reportId);

      attachments = await _reportService.getAttachments(widget.reportId);

      history = await _reportService.getStatusHistory(widget.reportId);

      debugPrint('DETAIL REPORT ID => ${widget.reportId}');

      debugPrint(
        'REPORT => '
        'ID:${report?.id} '
        'VENDEDOR:${report?.vendedorId}',
      );
      debugPrint('REPORT VENDEDOR ID => ${report?.vendedorId}');

      debugPrint('VENDEDOR ENCONTRADO => ${vendedor?.nome}');
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint('ERRO DETAILS: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> refresh() async {
    await loadDetails();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (report == null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),

        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                const Icon(Icons.error_outline, size: 70, color: Colors.red),

                const SizedBox(height: 16),

                const Text(
                  'Relatório não encontrado',

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: const Text('Voltar'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: refresh,

          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),

            slivers: [
              SliverToBoxAdapter(child: ReportDetailsHeader()),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [
                      ReportDetailsInfo(
                        report: report!,
                        vendedorNome: vendedor?.nome ?? 'Vendedor',
                      ),

                      const SizedBox(height: 20),
                      ReportDetailsSummary(report: report!),

                      const SizedBox(height: 24),
                      ReportDetailsProducts(products: products),

                      const SizedBox(height: 24),

                      ReportDetailsObservations(observations: observations),

                      const SizedBox(height: 24),

                      ReportDetailsAttachments(attachments: attachments),
                      const SizedBox(height: 24),

                      ReportDetailsActions(
                        status: report!.status,
                        onPdf: generatePdf,

                        onWhatsapp: shareWhatsapp,

                        onValidate: () {},

                        onEdit: () {
                          Navigator.pushAndRemoveUntil(
                            context,

                            MaterialPageRoute(
                              builder: (_) => VendorMainScreen(
                                initialIndex: 1,
                                editReportId: report!.id,
                              ),
                            ),

                            (route) => false,
                          );
                        },

                        onHistory: () {
                          showModalBottomSheet(
                            context: context,

                            isScrollControlled: true,

                            backgroundColor: Colors.white,

                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(28),
                              ),
                            ),

                            builder: (_) {
                              return ReportDetailsHistory(history: history);
                            },
                          );
                        },

                        onDelete: deleteReport,
                      ),
                      const SizedBox(height: 24),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: VendorBottomNavigation(
        currentIndex: 3,
        onTap: (index) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => VendorMainScreen(initialIndex: index),
            ),
            (route) => false,
          );
        },
      ),
    );
  }

  Future<void> deleteReport() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Eliminar Relatório'),

          content: const Text('Pretende eliminar este relatório?'),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancelar'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (confirm != true) {
      return;
    }

    await _reportService.deleteReport(report!.id);

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const VendorMainScreen(initialIndex: 3),
      ),
      (route) => false,
    );
  }

  Future<void> generatePdf() async {
    if (report == null) return;

    await _pdfService.generatePdf(
      report: report!,
      vendedor: vendedor,
      products: products,
      observations: observations,
      attachments: attachments,
    );
  }

  Future<void> shareWhatsapp() async {
    if (report == null) return;

    await _shareService.sharePdf(
      report: report!,
      vendedor: vendedor,
      products: products,
      observations: observations,
      attachments: attachments,
    );
  }
}
