import 'package:flutter/material.dart';

import '../screens/dashboard_screen.dart';
import '../screens/report_form_screen.dart';
import '../screens/products_screen.dart';
import '../screens/vendors_screen.dart';
import '../screens/more_screen.dart';
import '../screens/vendors/vendors_screen.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNav({super.key, required this.currentIndex});

  void navigate(BuildContext context, int index) {
    if (index == currentIndex) return;

    final pages = [
      const DashboardScreen(),
      const ReportFormScreen(),
      const ProductsScreen(),
      const VendorsScreen(),
      const MoreScreen(),
    ];

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => pages[index]),
    );
  }

  Widget navItem(
    BuildContext context,
    IconData icon,
    String label,
    bool active,
    int index,
  ) {
    return Expanded(
      child: InkWell(
        onTap: () => navigate(context, index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(
              icon,
              size: 22,
              color: active ? const Color(0xFF0D5BFF) : Colors.grey,
            ),

            const SizedBox(height: 4),

            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: active ? const Color(0xFF0D5BFF) : Colors.grey,
                fontWeight: active ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,

      decoration: const BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),

      child: Row(
        children: [
          navItem(context, Icons.home_filled, "Início", currentIndex == 0, 0),

          navItem(
            context,
            Icons.description_outlined,
            "Relatórios",
            currentIndex == 1,
            1,
          ),

          navItem(
            context,
            Icons.inventory_2_outlined,
            "Produtos",
            currentIndex == 2,
            2,
          ),

          navItem(
            context,
            Icons.people_outline,
            "Vendedores",
            currentIndex == 3,
            3,
          ),

          navItem(context, Icons.more_horiz, "Mais", currentIndex == 4, 4),
        ],
      ),
    );
  }
}
