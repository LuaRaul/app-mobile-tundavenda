import 'package:flutter/material.dart';

class VendorBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const VendorBottomNavigation({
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

        elevation: 0,

        backgroundColor: Colors.white,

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
            icon: Icon(Icons.add_circle_outline),
            activeIcon: Icon(Icons.add_circle),
            label: 'Novo',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.send_outlined),
            activeIcon: Icon(Icons.send),
            label: 'Solicitar',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            activeIcon: Icon(Icons.description),
            label: 'Relatórios',
          ),
        ],
      ),
    );
  }
}
