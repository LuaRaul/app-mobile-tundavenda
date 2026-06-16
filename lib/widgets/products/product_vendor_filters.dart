import 'package:flutter/material.dart';

class ProductVendorFilters extends StatelessWidget {
  final String selectedType;

  final int totalProducts;

  final int selectedCount;

  final ValueChanged<String?> onTypeChanged;

  final ValueChanged<bool?> onSelectAllChanged;

  const ProductVendorFilters({
    super.key,
    required this.selectedType,
    required this.totalProducts,
    required this.selectedCount,
    required this.onTypeChanged,
    required this.onSelectAllChanged,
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
            'Filtros',

            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),

          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            value: selectedType,

            decoration: InputDecoration(
              labelText: 'Tipo',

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

            items: const [
              DropdownMenuItem(value: 'Todos', child: Text('Todos os Tipos')),

              DropdownMenuItem(value: 'recargas', child: Text('Recargas')),

              DropdownMenuItem(value: 'cartões', child: Text('Cartões')),

              DropdownMenuItem(value: 'produtos', child: Text('Produtos')),

              DropdownMenuItem(value: 'serviços', child: Text('Serviços')),
            ],

            onChanged: onTypeChanged,
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),

              borderRadius: BorderRadius.circular(16),
            ),

            child: Row(
              children: [
                Checkbox(
                  value: totalProducts > 0 && selectedCount == totalProducts,

                  activeColor: const Color(0xFF2563EB),

                  onChanged: onSelectAllChanged,
                ),

                Expanded(
                  child: Text(
                    'Selecionar todos ($selectedCount/$totalProducts)',

                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),

                  decoration: BoxDecoration(
                    color: const Color(0xFFDBEAFE),

                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'Produtos',

                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF2563EB),
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        '$totalProducts',

                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,

                          color: Color(0xFF2563EB),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),

                  decoration: BoxDecoration(
                    color: const Color(0xFFD1FAE5),

                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'Selecionados',

                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF059669),
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        '$selectedCount',

                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,

                          color: Color(0xFF059669),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
