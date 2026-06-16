import 'package:flutter/material.dart';

import '../../screens/admin_request/admin_requests_screen.dart';

class AdminRequestsTabs extends StatelessWidget {
  final AdminRequestsTab selectedTab;
  final ValueChanged<AdminRequestsTab> onChanged;

  const AdminRequestsTabs({
    super.key,
    required this.selectedTab,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Expanded(
              child: _tabButton(
                title: 'Recebidas',
                icon: Icons.inbox_outlined,
                tab: AdminRequestsTab.received,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _tabButton(
                title: 'Configurar',
                icon: Icons.settings_outlined,
                tab: AdminRequestsTab.configure,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _tabButton(
                title: 'Permissões',
                icon: Icons.admin_panel_settings_outlined,
                tab: AdminRequestsTab.permissions,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabButton({
    required String title,
    required IconData icon,
    required AdminRequestsTab tab,
  }) {
    final bool active = selectedTab == tab;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => onChanged(tab),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF2563EB) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: active ? Colors.white : Colors.grey.shade600,
            ),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
