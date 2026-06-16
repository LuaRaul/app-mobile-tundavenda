import 'package:flutter/material.dart';

import '../../services/product_service.dart';

class EditProductDialog extends StatefulWidget {
  final Map<String, dynamic> product;

  const EditProductDialog({super.key, required this.product});

  @override
  State<EditProductDialog> createState() => _EditProductDialogState();
}

class _EditProductDialogState extends State<EditProductDialog> {
  final ProductService _service = ProductService();

  late TextEditingController nomeController;

  late TextEditingController tipoController;

  late TextEditingController precoController;

  bool isLoading = false;

  String? errorMessage;

  @override
  void initState() {
    super.initState();

    nomeController = TextEditingController(
      text: widget.product['nome']?.toString() ?? '',
    );

    tipoController = TextEditingController(
      text: widget.product['tipo']?.toString() ?? '',
    );

    precoController = TextEditingController(
      text: widget.product['precoVenda']?.toString() ?? '',
    );
  }

  Future<void> saveChanges() async {
    setState(() {
      errorMessage = null;
    });

    if (nomeController.text.trim().isEmpty) {
      setState(() {
        errorMessage = 'Informe o nome do produto.';
      });

      return;
    }

    if (tipoController.text.trim().isEmpty) {
      setState(() {
        errorMessage = 'Informe o tipo do produto.';
      });

      return;
    }

    if (precoController.text.trim().isEmpty) {
      setState(() {
        errorMessage = 'Informe o preço de venda.';
      });

      return;
    }

    final preco = double.tryParse(precoController.text.replaceAll(',', '.'));

    if (preco == null) {
      setState(() {
        errorMessage = 'Preço inválido.';
      });

      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      await _service.updateProduct(
        productId: widget.product['id'],

        nome: nomeController.text.trim(),

        tipo: tipoController.text.trim(),

        precoVenda: preco,
      );

      if (!mounted) return;

      Navigator.pop(context, {
        'success': true,
        'message': 'Produto atualizado com sucesso.',
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  InputDecoration inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,

      hintStyle: const TextStyle(color: Color(0xFF94A3B8)),

      prefixIcon: Icon(icon, color: const Color(0xFF64748B)),

      filled: true,

      fillColor: const Color(0xFFF8FAFC),

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),

        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),

        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),

        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
      ),
    );
  }

  @override
  void dispose() {
    nomeController.dispose();
    tipoController.dispose();
    precoController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Dialog(
      backgroundColor: Colors.transparent,

      insetPadding: const EdgeInsets.all(20),

      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),

        child: Container(
          width: screenWidth > 900 ? 700 : screenWidth * .92,

          padding: const EdgeInsets.all(28),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(22),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),

                blurRadius: 35,

                offset: const Offset(0, 12),
              ),
            ],
          ),

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Editar Produto',

                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                const Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Nome do Produto',

                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: nomeController,

                  decoration: inputDecoration(
                    hint: 'Nome do produto',

                    icon: Icons.inventory_2_outlined,
                  ),
                ),

                const SizedBox(height: 22),

                const Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Tipo',

                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: tipoController,

                  decoration: inputDecoration(
                    hint: 'Tipo',

                    icon: Icons.category_outlined,
                  ),
                ),

                const SizedBox(height: 22),

                const Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Preço de Venda',

                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: precoController,

                  keyboardType: TextInputType.number,

                  decoration: inputDecoration(
                    hint: 'Preço',

                    icon: Icons.attach_money,
                  ),
                ),

                if (errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 18),

                    child: Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.red.shade50,

                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Text(
                        errorMessage!,

                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 58),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        child: const Text('Cancelar'),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: isLoading ? null : saveChanges,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2563EB),

                          minimumSize: const Size(0, 58),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,

                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Guardar Alterações',

                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
