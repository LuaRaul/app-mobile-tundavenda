import 'package:flutter/material.dart';

import '../../models/admin_report_tab.dart';

import '../../screens/admin_reports/admin_report_details_screen.dart';

import '../../services/admin_reports_service.dart';

import 'admin_report_card.dart';

class AdminReportsList extends StatefulWidget {
  final AdminReportTab selectedTab;

  final DateTime? selectedDate;

  final int? selectedVendorId;

  final bool showAllDays;

  const AdminReportsList({
    super.key,
    required this.selectedTab,
    required this.selectedDate,
    required this.selectedVendorId,
    required this.showAllDays,
  });

  @override
  State<AdminReportsList> createState() => _AdminReportsListState();
}

class _AdminReportsListState extends State<AdminReportsList> {
  final AdminReportsService _service = AdminReportsService();

  bool loading = true;

  List<AdminReportListItem> reports = [];

  @override
  void initState() {
    super.initState();

    _loadReports();
  }

  @override
  void didUpdateWidget(covariant AdminReportsList oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedDate != widget.selectedDate ||
        oldWidget.selectedVendorId != widget.selectedVendorId ||
        oldWidget.showAllDays != widget.showAllDays ||
        oldWidget.selectedTab != widget.selectedTab) {
      _loadReports();
    }
  }

  Future<void> _loadReports() async {
    setState(() {
      loading = true;
    });

    if (widget.selectedTab != AdminReportTab.individual) {
      reports = [];

      if (mounted) {
        setState(() {
          loading = false;
        });
      }

      return;
    }

    reports = await _service.getIndividualReports(
      selectedDate: widget.selectedDate,
      selectedVendorId: widget.selectedVendorId,
      showAllDays: widget.showAllDays,
    );

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.selectedTab != AdminReportTab.individual) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Text(
            'Módulo em desenvolvimento',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      );
    }

    if (loading) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (reports.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.description_outlined, size: 70, color: Colors.grey),

            SizedBox(height: 12),

            Text(
              'Nenhum relatório encontrado',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final report = reports[index];

          return AdminReportCard(
            reportId: report.id,

            vendedor: report.vendedorNome,

            data: report.dataRelatorio,

            totalVendas: report.totalVendas,

            totalLucro: report.totalLucro,

            totalItens: report.totalItens,

            status: report.status,

            onTap: () async {
              final result = await Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (_) => AdminReportDetailsScreen(reportId: report.id),
                ),
              );

              if (result == true) {
                await _loadReports();
              }
            },
          );
        }, childCount: reports.length),
      ),
    );
  }
}
