import 'package:flutter/material.dart';

import '../../widgets/admin_requests/admin_requests_header.dart';
import '../../widgets/admin_requests/admin_requests_stats.dart';
import '../../widgets/admin_requests/admin_requests_tabs.dart';
import '../../widgets/admin_requests/admin_requests_received_tab.dart';
import '../../widgets/admin_requests/admin_requests_configure_tab.dart';
import '../../widgets/admin_requests/admin_requests_permissions_tab.dart';
import '../../widgets/navigation/app_bottom_navigation.dart'
    show AppBottomNavigation;
import '../main/main_screen.dart' show MainScreen;

enum AdminRequestsTab { received, configure, permissions }

class AdminRequestsScreen extends StatefulWidget {
  const AdminRequestsScreen({super.key});

  @override
  State<AdminRequestsScreen> createState() => _AdminRequestsScreenState();
}

class _AdminRequestsScreenState extends State<AdminRequestsScreen> {
  AdminRequestsTab selectedTab = AdminRequestsTab.received;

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
            const SliverToBoxAdapter(child: AdminRequestsHeader()),

            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            const SliverToBoxAdapter(child: AdminRequestsStats()),

            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            SliverToBoxAdapter(
              child: AdminRequestsTabs(
                selectedTab: selectedTab,
                onChanged: (tab) {
                  setState(() {
                    selectedTab = tab;
                  });
                },
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),

            ..._buildCurrentTab(),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 4,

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

  List<Widget> _buildCurrentTab() {
    switch (selectedTab) {
      case AdminRequestsTab.received:
        return [const SliverToBoxAdapter(child: AdminRequestsReceivedTab())];

      case AdminRequestsTab.configure:
        return [const SliverToBoxAdapter(child: AdminRequestsConfigureTab())];

      case AdminRequestsTab.permissions:
        return [const SliverToBoxAdapter(child: AdminRequestsPermissionsTab())];
    }
  }
}
