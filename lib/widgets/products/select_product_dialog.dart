import 'package:flutter/material.dart';

class SelectProductDialog extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  const SelectProductDialog({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Selecionar Produto'),

      content: SizedBox(
        width: 450,
        height: 400,

        child: products.isEmpty
            ? const Center(child: Text('Nenhum produto encontrado.'))
            : ListView.builder(
                itemCount: products.length,

                itemBuilder: (context, index) {
                  final product = products[index];

                  return ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.inventory_2)),

                    title: Text(product['nome'].toString()),

                    subtitle: Text(product['tipo'].toString()),

                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),

                    onTap: () {
                      Navigator.pop(context, product);
                    },
                  );
                },
              ),
      ),
    );
  }
}
