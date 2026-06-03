import 'package:flutter/material.dart';

class DashboardChart extends StatefulWidget {
  const DashboardChart({super.key});

  @override
  State<DashboardChart> createState() => _DashboardChartState();
}

class _DashboardChartState extends State<DashboardChart> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(16),

          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Vendas",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                _tabButton("Por Dia", 0),

                const SizedBox(width: 8),

                _tabButton("Vendedores", 1),

                const SizedBox(width: 8),

                _tabButton("Produtos", 2),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 220,

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,

                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [
                  _bar(80, "Seg"),
                  _bar(130, "Ter"),
                  _bar(100, "Qua"),
                  _bar(170, "Qui"),
                  _bar(120, "Sex"),
                  _bar(150, "Sáb"),
                  _bar(190, "Dom"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    final active = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

        decoration: BoxDecoration(
          color: active ? const Color(0xFF2563EB) : Colors.grey.shade100,

          borderRadius: BorderRadius.circular(10),
        ),

        child: Text(
          title,

          style: TextStyle(
            color: active ? Colors.white : Colors.black87,

            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _bar(double height, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,

      children: [
        Container(
          width: 24,
          height: height,

          decoration: BoxDecoration(
            color: const Color(0xFF2563EB),

            borderRadius: BorderRadius.circular(10),
          ),
        ),

        const SizedBox(height: 8),

        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
