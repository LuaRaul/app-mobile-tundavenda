import 'package:flutter/material.dart';

import '../../db/app_database.dart';

import '../../services/admin_reports_service.dart';
import '../../services/report_service.dart';

import '../../services/pdf/report_pdf_service.dart';
import '../../services/share/report_share_service.dart';

import '../../widgets/navigation/app_bottom_navigation.dart';

import '../../widgets/vendor_reports/report_details_info.dart';
import '../../widgets/vendor_reports/report_details_summary.dart';
import '../../widgets/vendor_reports/report_details_products.dart';
import '../../widgets/vendor_reports/report_details_observations.dart';
import '../../widgets/vendor_reports/report_details_attachments.dart';
import '../../widgets/vendor_reports/report_details_history.dart';
import '../../widgets/vendor_reports/report_details_actions.dart';
import '../../widgets/admin_reports/admin_report_details_header.dart';
import '../main/main_screen.dart';

class AdminReportDetailsScreen extends StatefulWidget {
  final int reportId;

  const AdminReportDetailsScreen({super.key, required this.reportId});

  @override
  State<AdminReportDetailsScreen> createState() =>
      _AdminReportDetailsScreenState();
}

class _AdminReportDetailsScreenState extends State<AdminReportDetailsScreen> {
  final ReportService _reportService = ReportService();

  final AdminReportsService _adminService = AdminReportsService();

  final ReportPdfService _pdfService = ReportPdfService();

  final ReportShareService _shareService = ReportShareService();

  bool loading = true;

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
      setState(() {
        loading = true;
      });

      products = [];
      observations = [];
      attachments = [];
      history = [];

      report = await _reportService.getReportById(widget.reportId);

      if (report == null) {
        return;
      }

      vendedor = await _reportService.getReportVendor(report!.vendedorId);

      products = await _reportService.getReportProductDetails(widget.reportId);

      observations = await _reportService.getObservations(widget.reportId);

      attachments = await _reportService.getAttachments(widget.reportId);

      history = await _reportService.getStatusHistory(widget.reportId);
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Future<void> validateReport() async {
    await _adminService.validateReport(widget.reportId);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Relatório validado com sucesso')),
    );

    await loadDetails();
  }

  Future<void> rejectReport() async {
    await _adminService.rejectReport(widget.reportId);

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Relatório rejeitado')));

    await loadDetails();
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

  Future<void> deleteReport() async {
    final confirm = await showDialog<bool>(
      context: context,

      builder: (_) => AlertDialog(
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
      ),
    );

    if (confirm != true) {
      return;
    }

    await _reportService.deleteReport(report!.id);

    if (!mounted) return;

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (report == null) {
      return const Scaffold(
        body: Center(child: Text('Relatório não encontrado')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: RefreshIndicator(
        onRefresh: loadDetails,

        child: ListView(
          children: [
            AdminReportDetailsHeader(
              reportId: report!.id,
              vendedorNome: vendedor?.nome ?? 'Vendedor',
            ),

            Padding(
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
                    showAdminActions: true,

                    onValidate: validateReport,

                    onReject: rejectReport,

                    onPdf: generatePdf,

                    onWhatsapp: shareWhatsapp,

                    onEdit: () {},

                    onHistory: () {
                      showModalBottomSheet(
                        context: context,

                        isScrollControlled: true,

                        builder: (_) => ReportDetailsHistory(history: history),
                      );
                    },

                    onDelete: deleteReport,
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 3,

        onTap: (index) {
          Navigator.pushAndRemoveUntil(
            context,

            MaterialPageRoute(builder: (_) => MainScreen(initialIndex: index)),

            (route) => false,
          );
        },
      ),
    );
  }
}
