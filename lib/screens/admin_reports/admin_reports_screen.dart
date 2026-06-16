import 'package:flutter/material.dart';

import '../../models/admin_report_tab.dart';

import '../../widgets/admin_reports/admin_reports_header.dart';
import '../../widgets/admin_reports/admin_reports_stats.dart';
import '../../widgets/admin_reports/admin_reports_tabs.dart';
import '../../widgets/admin_reports/admin_reports_filters.dart';
import '../../widgets/admin_reports/admin_reports_list.dart';

class AdminReportsScreen extends StatefulWidget {
  const AdminReportsScreen({super.key});

  @override
  State<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends State<AdminReportsScreen> {
  AdminReportTab selectedTab = AdminReportTab.individual;

  DateTime? selectedDate;

  int? selectedVendorId;

  bool showAllDays = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: RefreshIndicator(
        onRefresh: () async {
          if (mounted) {
            setState(() {});
          }
        },

        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),

          slivers: [
            SliverToBoxAdapter(child: const SizedBox(height: 32)),
            SliverToBoxAdapter(child: const AdminReportsHeader()),

            SliverToBoxAdapter(child: const SizedBox(height: 16)),

            SliverToBoxAdapter(child: const AdminReportsStats()),

            SliverToBoxAdapter(child: const SizedBox(height: 16)),

            SliverToBoxAdapter(
              child: AdminReportsTabs(
                selectedTab: selectedTab,

                onChanged: (tab) {
                  setState(() {
                    selectedTab = tab;
                  });
                },
              ),
            ),

            SliverToBoxAdapter(child: const SizedBox(height: 16)),

            SliverToBoxAdapter(
              child: AdminReportsFilters(
                selectedDate: selectedDate,

                selectedVendorId: selectedVendorId,

                showAllDays: showAllDays,

                onDateChanged: (date) {
                  setState(() {
                    selectedDate = date;
                  });
                },

                onVendorChanged: (vendorId) {
                  setState(() {
                    selectedVendorId = vendorId;
                  });
                },

                onShowAllDaysChanged: (value) {
                  setState(() {
                    showAllDays = value;
                  });
                },
              ),
            ),

            SliverToBoxAdapter(child: const SizedBox(height: 16)),

            AdminReportsList(
              selectedTab: selectedTab,

              selectedDate: selectedDate,

              selectedVendorId: selectedVendorId,

              showAllDays: showAllDays,
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}
