import 'package:flutter/material.dart';

class SalesChart extends StatelessWidget {
  const SalesChart({super.key});

  Widget buildBar(double height, String day, bool active) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 12,
          height: height,

          decoration: BoxDecoration(
            color: const Color(0xFF22C55E),
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        const SizedBox(height: 10),

        Container(
          padding: active
              ? const EdgeInsets.symmetric(horizontal: 6, vertical: 2)
              : EdgeInsets.zero,

          decoration: active
              ? BoxDecoration(
                  color: const Color(0xFF0D5BFF),
                  borderRadius: BorderRadius.circular(6),
                )
              : null,

          child: Text(
            day,
            style: TextStyle(
              fontSize: 8,
              color: active ? Colors.white : Colors.grey,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }

  Widget leftLabel(String value) {
    return SizedBox(
      height: 50,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          value,
          style: const TextStyle(color: Colors.grey, fontSize: 10),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.03), blurRadius: 10),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: const [
              Text(
                "Vendas por dia (MT)",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),

              Text(
                "Ver mais",
                style: TextStyle(color: Color(0xFF0D5BFF), fontSize: 12),
              ),
            ],
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 140,

            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    leftLabel("150k"),
                    leftLabel("100k"),
                    leftLabel("50k"),
                    leftLabel("0"),
                  ],
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,

                    crossAxisAlignment: CrossAxisAlignment.end,

                    children: [
                      buildBar(95, "18 Mai", false),

                      buildBar(90, "19 Mai", false),

                      buildBar(55, "20 Mai", false),

                      buildBar(105, "21 Mai", false),

                      buildBar(120, "22 Mai", false),

                      buildBar(100, "23 Mai", false),

                      buildBar(110, "24 Mai", true),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
