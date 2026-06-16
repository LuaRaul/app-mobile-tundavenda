import 'package:flutter/material.dart';

import '../../models/admin_report_tab.dart';

class AdminReportsTabs extends StatelessWidget {
  final AdminReportTab selectedTab;
  final Function(AdminReportTab) onChanged;

  const AdminReportsTabs({
    super.key,
    required this.selectedTab,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      margin: const EdgeInsets.symmetric(horizontal: 16),

      decoration: BoxDecoration(
        color: const Color(0xFFF4F6FA),

        borderRadius: BorderRadius.circular(18),
      ),

      child: ListView(
        scrollDirection: Axis.horizontal,

        children: [
          _item(
            icon: Icons.description_outlined,
            label: 'Consol.',
            tab: AdminReportTab.consolidated,
          ),

          _item(
            icon: Icons.account_balance_wallet_outlined,
            label: 'Financ.',
            tab: AdminReportTab.financial,
          ),

          _item(
            icon: Icons.inventory_2_outlined,
            label: 'Restos',
            tab: AdminReportTab.leftovers,
          ),

          _item(
            icon: Icons.bar_chart_outlined,
            label: 'Stats.',
            tab: AdminReportTab.statistics,
          ),

          _item(
            icon: Icons.pie_chart_outline,
            label: 'Indiv.',
            tab: AdminReportTab.individual,
          ),

          _item(
            icon: Icons.event_busy_outlined,
            label: 'Falta',
            tab: AdminReportTab.absences,
          ),
        ],
      ),
    );
  }

  Widget _item({
    required IconData icon,
    required String label,
    required AdminReportTab tab,
  }) {
    final active = selectedTab == tab;

    return GestureDetector(
      onTap: () => onChanged(tab),

      child: Container(
        width: 95,

        margin: const EdgeInsets.all(6),

        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,

          borderRadius: BorderRadius.circular(16),

          boxShadow: active
              ? [BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 8)]
              : null,
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, color: active ? const Color(0xFF2563EB) : Colors.grey),

            const SizedBox(height: 4),

            Text(
              label,

              style: TextStyle(
                color: active ? Colors.black87 : Colors.grey,

                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
