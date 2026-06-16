import 'package:flutter/material.dart';

enum VendorRequestsTab { pending, approved, rejected }

class VendorRequestsTabs extends StatelessWidget {
  final VendorRequestsTab selectedTab;

  final ValueChanged<VendorRequestsTab> onChanged;

  const VendorRequestsTabs({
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
                title: 'Pendentes',
                icon: Icons.schedule_outlined,
                tab: VendorRequestsTab.pending,
              ),
            ),

            const SizedBox(width: 6),

            Expanded(
              child: _tabButton(
                title: 'Aprovadas',
                icon: Icons.check_circle_outline,
                tab: VendorRequestsTab.approved,
              ),
            ),

            const SizedBox(width: 6),

            Expanded(
              child: _tabButton(
                title: 'Rejeitadas',
                icon: Icons.cancel_outlined,
                tab: VendorRequestsTab.rejected,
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
    required VendorRequestsTab tab,
  }) {
    final active = selectedTab == tab;

    return InkWell(
      borderRadius: BorderRadius.circular(14),

      onTap: () {
        onChanged(tab);
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(vertical: 12),

        decoration: BoxDecoration(
          color: active ? const Color(0xFF2563EB) : Colors.transparent,

          borderRadius: BorderRadius.circular(14),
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
