import 'package:flutter/material.dart';

class ProductTile extends StatelessWidget {
  final Map<String, dynamic> product;

  final VoidCallback? onView;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ProductTile({
    super.key,
    required this.product,
    this.onView,
    this.onEdit,
    this.onDelete,
  });

  String formatPrice(dynamic value) {
    final price = double.tryParse(value.toString()) ?? 0;

    return '${price.toStringAsFixed(0)} Kz';
  }

  @override
  Widget build(BuildContext context) {
    final nome = product['nome']?.toString() ?? '';

    final tipo = product['tipo']?.toString() ?? '';

    final vendedores = product['vendedores'] ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),

      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // RADIO
          Padding(
            padding: const EdgeInsets.only(top: 2),

            child: Container(
              width: 18,
              height: 18,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                border: Border.all(color: const Color(0xFF2563EB), width: 1.5),
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  nome,

                  maxLines: 2,

                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 14,

                    fontWeight: FontWeight.w700,

                    color: Color(0xFF111827),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  tipo,

                  style: const TextStyle(
                    fontSize: 12,

                    color: Color(0xFF6B7280),
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  formatPrice(product['precoVenda']),

                  style: const TextStyle(
                    fontSize: 15,

                    fontWeight: FontWeight.w600,

                    color: Color(0xFF374151),
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    const Icon(
                      Icons.people_outline,
                      size: 14,

                      color: Color(0xFF6B7280),
                    ),

                    const SizedBox(width: 4),

                    Text(
                      '$vendedores vendedores',

                      style: const TextStyle(
                        fontSize: 11,

                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Row(
            mainAxisSize: MainAxisSize.min,

            children: [
              InkWell(
                onTap: onView,

                borderRadius: BorderRadius.circular(20),

                child: Container(
                  width: 30,
                  height: 30,

                  alignment: Alignment.center,

                  child: const Icon(
                    Icons.people_outline,

                    size: 18,

                    color: Color(0xFF2563EB),
                  ),
                ),
              ),

              InkWell(
                onTap: onEdit,

                borderRadius: BorderRadius.circular(20),

                child: Container(
                  width: 30,
                  height: 30,

                  alignment: Alignment.center,

                  child: const Icon(
                    Icons.edit_outlined,

                    size: 18,

                    color: Color(0xFF111827),
                  ),
                ),
              ),

              InkWell(
                onTap: onDelete,

                borderRadius: BorderRadius.circular(20),

                child: Container(
                  width: 30,
                  height: 30,

                  alignment: Alignment.center,

                  child: const Icon(
                    Icons.delete_outline,

                    size: 18,

                    color: Color(0xFFEF4444),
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
