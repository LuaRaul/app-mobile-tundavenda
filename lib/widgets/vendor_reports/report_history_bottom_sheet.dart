import 'package:flutter/material.dart';
import 'package:meu_app/db/app_database.dart';

class ReportHistoryBottomSheet extends StatelessWidget {
  final Report report;

  const ReportHistoryBottomSheet({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Container(
            width: 50,
            height: 5,

            decoration: BoxDecoration(
              color: Colors.grey.shade300,

              borderRadius: BorderRadius.circular(20),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Histórico do Relatório',

            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          ListTile(
            leading: const Icon(Icons.add_circle_outline, color: Colors.blue),

            title: const Text('Criado'),

            subtitle: Text(report.createdAt.toString()),
          ),

          if (report.updatedAt != null)
            ListTile(
              leading: const Icon(Icons.send_outlined, color: Colors.orange),

              title: const Text('Submetido'),

              subtitle: Text(report.updatedAt!),
            ),
        ],
      ),
    );
  }
}
