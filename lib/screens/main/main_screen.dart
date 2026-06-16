import 'package:flutter/material.dart';
import 'package:meu_app/screens/admin_reports/admin_reports_screen.dart';

import '/screens/dashboard_screen.dart';
import '/screens/products/products_screen.dart';
import '/screens/vendors/vendors_screen.dart';

import '../../widgets/navigation/app_bottom_navigation.dart';

class MainScreen extends StatefulWidget {
  final int initialIndex;

  const MainScreen({super.key, this.initialIndex = 0});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();

    currentIndex = widget.initialIndex;
  }

  void changeTab(int index) {
    if (currentIndex == index) {
      return;
    }

    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      // DASHBOARD
      const DashboardScreen(),

      // PRODUTOS
      const ProductsScreen(),

      // VENDEDORES
      const VendorsScreen(),
      // RELATÓRIOS
      const AdminReportsScreen(),
      /*
      Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),

        appBar: AppBar(title: const Text('Relatórios')),

        body: const Center(child: Text('Módulo em desenvolvimento')),
      ),*/

      // CONFIGURAÇÕES
      Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),

        appBar: AppBar(title: const Text('Configurações')),

        body: const Center(child: Text('Módulo em desenvolvimento')),
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: currentIndex,

        onTap: changeTab,
      ),
    );
  }
}
