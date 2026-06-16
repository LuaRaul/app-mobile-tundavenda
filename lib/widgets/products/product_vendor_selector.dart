import 'package:flutter/material.dart';

import '../../db/app_database.dart';

class ProductVendorSelector extends StatelessWidget {
  final List<User> vendedores;

  final User? selectedVendor;

  final ValueChanged<User?> onVendorChanged;

  const ProductVendorSelector({
    super.key,
    required this.vendedores,
    required this.selectedVendor,
    required this.onVendorChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),

            blurRadius: 12,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            'Selecionar Vendedor',

            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),

          const SizedBox(height: 16),

          DropdownButtonFormField<User>(
            value: selectedVendor,

            isExpanded: true,

            decoration: InputDecoration(
              filled: true,

              fillColor: const Color(0xFFF8FAFC),

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),

                borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),

                borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),

                borderSide: const BorderSide(
                  color: Color(0xFF2563EB),
                  width: 2,
                ),
              ),
            ),

            hint: const Text('Escolher vendedor'),

            items: vendedores.map((vendedor) {
              return DropdownMenuItem<User>(
                value: vendedor,

                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,

                      backgroundColor: const Color(0xFFDBEAFE),

                      child: Text(
                        vendedor.nome.substring(0, 1).toUpperCase(),

                        style: const TextStyle(
                          color: Color(0xFF2563EB),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Text(vendedor.nome, overflow: TextOverflow.ellipsis),
                  ],
                ),
              );
            }).toList(),

            onChanged: onVendorChanged,
          ),

          if (selectedVendor != null) ...[
            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

              decoration: BoxDecoration(
                color: const Color(0xFFDBEAFE),

                borderRadius: BorderRadius.circular(12),
              ),

              child: Row(
                children: [
                  const Icon(Icons.person, size: 18, color: Color(0xFF2563EB)),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      selectedVendor!.nome,

                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
