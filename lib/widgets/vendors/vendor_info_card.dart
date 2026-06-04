import 'package:flutter/material.dart';

class VendorInfoCard extends StatelessWidget {
  const VendorInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FB),

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: const Color(0xFFEAF2FF),

              borderRadius: BorderRadius.circular(12),
            ),

            child: const Icon(
              Icons.info_outline,
              color: Color(0xFF0D5BFF),
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Informação',

                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,

                    color: Color(0xFF1F2937),
                  ),
                ),

                SizedBox(height: 6),

                Text(
                  'Como gestor, pode criar vendedores e partilhar as credenciais de acesso. Cada vendedor estará associado apenas à sua conta.',

                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,

                    color: Color(0xFF6B7280),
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
