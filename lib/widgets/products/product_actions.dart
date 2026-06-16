import 'package:flutter/material.dart';

import 'product_action_card.dart';

class ProductActions extends StatelessWidget {
  final VoidCallback onManageStock;

  final VoidCallback onAddProduct;

  final VoidCallback onManageTypes;

  final VoidCallback onProductsByVendor;

  const ProductActions({
    super.key,
    required this.onManageStock,
    required this.onAddProduct,
    required this.onManageTypes,
    required this.onProductsByVendor,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,

      physics: const NeverScrollableScrollPhysics(),

      crossAxisCount: 2,

      crossAxisSpacing: 10,

      mainAxisSpacing: 10,

      childAspectRatio: 1.7,

      children: [
        ProductActionCard(
          icon: Icons.inventory_2_outlined,

          title: 'Gerir Stock',

          onTap: onManageStock,
        ),

        ProductActionCard(
          icon: Icons.add_box_outlined,

          title: 'Adicionar Produto',

          onTap: onAddProduct,
        ),

        ProductActionCard(
          icon: Icons.category_outlined,

          title: 'Gerir Tipos',

          onTap: onManageTypes,
        ),

        ProductActionCard(
          icon: Icons.people_outline,

          title: 'Por Vendedor',

          onTap: onProductsByVendor,
        ),
      ],
    );
  }
}
