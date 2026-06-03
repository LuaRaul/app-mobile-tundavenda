import 'package:flutter/material.dart';

class ReportSummary extends StatelessWidget {
  final int totalItens;
  final double totalVenda;

  const ReportSummary({
    super.key,
    required this.totalItens,
    required this.totalVenda,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text("Total Itens", style: TextStyle(color: Colors.grey)),

              const SizedBox(height: 5),

              Text(
                totalItens.toString(),

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [
              const Text("Total Venda", style: TextStyle(color: Colors.grey)),

              const SizedBox(height: 5),

              Text(
                "${totalVenda.toStringAsFixed(2)} MT",

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
