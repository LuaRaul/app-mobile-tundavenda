import 'package:flutter/material.dart';

class ProductVendorProductsList extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  final Set<int> selectedProducts;

  final Function(int productId, bool checked) onChanged;

  const ProductVendorProductsList({
    super.key,
    required this.products,
    required this.selectedProducts,
    required this.onChanged,
  });

  IconData getIcon(String tipo) {
    switch (tipo.toLowerCase()) {
      case 'recargas':
        return Icons.phone_android;

      case 'cartões':
        return Icons.credit_card;

      case 'produtos':
        return Icons.inventory_2;

      default:
        return Icons.shopping_bag;
    }
  }

  Color getColor(String tipo) {
    switch (tipo.toLowerCase()) {
      case 'recargas':
        return const Color(0xFF2563EB);

      case 'cartões':
        return const Color(0xFF7C3AED);

      case 'produtos':
        return const Color(0xFF059669);

      default:
        return const Color(0xFF64748B);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(30),

        child: const Center(
          child: Column(
            children: [
              Icon(Icons.inventory_2_outlined, size: 60, color: Colors.grey),

              SizedBox(height: 12),

              Text(
                'Nenhum produto encontrado',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),

      child: Column(
        children: products.map((product) {
          final productId = product['id'] as int;

          final nome = product['nome']?.toString() ?? '';

          final tipo = product['tipo']?.toString() ?? '';

          final preco = product['precoVenda'];

          final selected = selectedProducts.contains(productId);

          final color = getColor(tipo);

          return Container(
            margin: const EdgeInsets.only(bottom: 12),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(20),

              border: Border.all(
                color: selected ? color : const Color(0xFFE5E7EB),
                width: selected ? 2 : 1,
              ),

              boxShadow: const [
                BoxShadow(
                  color: Color(0x08000000),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),

            child: CheckboxListTile(
              value: selected,

              controlAffinity: ListTileControlAffinity.trailing,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),

              secondary: CircleAvatar(
                radius: 22,

                backgroundColor: color.withAlpha(40),

                child: Icon(getIcon(tipo), color: color),
              ),

              title: Text(
                nome,

                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),

                      decoration: BoxDecoration(
                        color: color.withAlpha(30),

                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Text(
                        tipo,

                        style: TextStyle(
                          color: color,

                          fontWeight: FontWeight.w600,

                          fontSize: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Preço: ${preco ?? 0} Kz',

                      style: const TextStyle(color: Color(0xFF6B7280)),
                    ),
                  ],
                ),
              ),

              onChanged: (value) {
                onChanged(productId, value ?? false);
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
