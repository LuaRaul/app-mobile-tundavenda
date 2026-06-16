import 'package:flutter/material.dart';

import '../../db/app_database.dart';

class ProductVendorSelectedInfo extends StatelessWidget {
  final User? selectedVendor;

  final int selectedProductsCount;

  const ProductVendorSelectedInfo({
    super.key,
    required this.selectedVendor,
    required this.selectedProductsCount,
  });

  @override
  Widget build(BuildContext context) {
    if (selectedVendor == null) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFDBEAFE)),

        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 26,

            backgroundColor: const Color(0xFFDBEAFE),

            child: Text(
              selectedVendor!.nome.substring(0, 1).toUpperCase(),

              style: const TextStyle(
                color: Color(0xFF2563EB),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  'Vendedor Selecionado',

                  style: TextStyle(color: Color(0xFF6B7280), fontSize: 12),
                ),

                const SizedBox(height: 4),

                Text(
                  selectedVendor!.nome,

                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  '$selectedProductsCount produtos atribuídos',

                  style: const TextStyle(
                    color: Color(0xFF2563EB),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

            decoration: BoxDecoration(
              color: const Color(0xFFD1FAE5),

              borderRadius: BorderRadius.circular(12),
            ),

            child: const Icon(
              Icons.check_circle,
              color: Color(0xFF059669),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
