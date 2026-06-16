import 'package:flutter/material.dart';
import 'package:meu_app/screens/vendor_requests/vendor_requests_screen.dart';

import '../../widgets/vendor_dashboard/vendor_bottom_navigation.dart';

import 'vendor_dashboard_screen.dart';
import '../vendor_reports/create_report_screen.dart';
import '../vendor_reports/reports_history_screen.dart';

class VendorMainScreen extends StatefulWidget {
  final int initialIndex;
  final int? editReportId;

  const VendorMainScreen({super.key, this.initialIndex = 0, this.editReportId});

  @override
  State<VendorMainScreen> createState() => _VendorMainScreenState();
}

class _VendorMainScreenState extends State<VendorMainScreen> {
  late int currentIndex;

  int? editReportId;

  @override
  void initState() {
    super.initState();

    currentIndex = widget.initialIndex;
    editReportId = widget.editReportId;
  }

  void changeTab(int index) {
    setState(() {
      // Sempre que clicar em NOVO
      // limpa qualquer relatório em edição
      if (index == 1) {
        editReportId = null;
      }

      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      VendorDashboardScreen(onChangeTab: changeTab),
      CreateReportScreen(key: ValueKey(editReportId), reportId: editReportId),

      const VendorRequestsScreen(),

      const ReportsHistoryScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: VendorBottomNavigation(
        currentIndex: currentIndex,
        onTap: changeTab,
      ),
    );
  }
}
