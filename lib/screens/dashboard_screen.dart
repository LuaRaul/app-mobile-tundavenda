import 'package:flutter/material.dart';

import '../widgets/custom_bottom_nav.dart';
import '../widgets/dashboard/dashboard_header.dart';
import '../widgets/dashboard/dashboard_stats_cards.dart';
import '../widgets/dashboard/dashboard_statistics.dart';
import '../widgets/dashboard/dashboard_chart.dart';
import '../widgets/dashboard/dashboard_actions.dart';
import '../widgets/dashboard/dashboard_recent_reports.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      bottomNavigationBar: const CustomBottomNav(currentIndex: 0),

      body: const SingleChildScrollView(
        child: Column(
          children: [
            DashboardHeader(),
            DashboardStatsCards(),
            SizedBox(height: 12),
            DashboardStatistics(),
            SizedBox(height: 12),
            DashboardChart(),
            SizedBox(height: 12),
            DashboardActions(),
            SizedBox(height: 12),
            DashboardRecentReports(),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
