import 'package:flutter/material.dart';

class ReportHeader extends StatelessWidget {
  final VoidCallback onBack;
  final bool isEditing;
  const ReportHeader({super.key, required this.onBack, this.isEditing = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
        ),

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              InkWell(
                onTap: onBack,

                borderRadius: BorderRadius.circular(12),

                child: Container(
                  width: 42,
                  height: 42,

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEditing ? 'Editar Relatório' : 'Novo Relatório',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Registo diário de vendas',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
