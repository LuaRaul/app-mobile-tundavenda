import 'package:flutter/material.dart';

import '../../services/dashboard_service.dart';

class DashboardChart extends StatefulWidget {
  const DashboardChart({super.key});

  @override
  State<DashboardChart> createState() => _DashboardChartState();
}

class _DashboardChartState extends State<DashboardChart> {
  final DashboardService _service = DashboardService();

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
              height: 240,

              child: FutureBuilder<List<ChartItem>>(
                future: _loadChartData(),

                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('Sem dados disponíveis'));
                  }

                  final items = snapshot.data!;

                  double maxValue = 0;

                  for (final item in items) {
                    if (item.value > maxValue) {
                      maxValue = item.value;
                    }
                  }

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,

                      children: items.map((item) {
                        final double height = maxValue == 0
                            ? 20.0
                            : ((item.value / maxValue) * 180).toDouble();

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),

                          child: _bar(height, item.label),
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<List<ChartItem>> _loadChartData() async {
    switch (selectedTab) {
      case 1:
        return _service.getTopVendors();

      case 2:
        return _service.getTopProducts();

      default:
        return _service.getSalesLast7Days();
    }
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
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),

          width: 26,
          height: height,

          decoration: BoxDecoration(
            color: const Color(0xFF2563EB),

            borderRadius: BorderRadius.circular(10),
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          width: 70,

          child: Text(
            label,

            textAlign: TextAlign.center,

            maxLines: 3,

            overflow: TextOverflow.ellipsis,

            style: const TextStyle(fontSize: 11),
          ),
        ),
      ],
    );
  }
}
