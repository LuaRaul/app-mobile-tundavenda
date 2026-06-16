import 'package:flutter/material.dart';

class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;

  final Function(int) onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),

            blurRadius: 20,

            offset: const Offset(0, -2),
          ),
        ],
      ),

      child: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: onTap,

        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,

        elevation: 0,

        selectedItemColor: const Color(0xFF2563EB),

        unselectedItemColor: const Color(0xFF94A3B8),

        selectedFontSize: 12,

        unselectedFontSize: 12,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),

            activeIcon: Icon(Icons.home),

            label: 'Início',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),

            activeIcon: Icon(Icons.inventory_2),

            label: 'Produtos',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),

            activeIcon: Icon(Icons.people),

            label: 'Vendedores',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),

            activeIcon: Icon(Icons.bar_chart),

            label: 'Relatórios',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),

            activeIcon: Icon(Icons.settings),

            label: 'Config.',
          ),
        ],
      ),
    );
  }
}
