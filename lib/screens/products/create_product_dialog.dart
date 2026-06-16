import 'package:flutter/material.dart';

import '../../services/product_service.dart';

class CreateProductDialog extends StatefulWidget {
  const CreateProductDialog({super.key});

  @override
  State<CreateProductDialog> createState() => _CreateProductDialogState();
}

class _CreateProductDialogState extends State<CreateProductDialog> {
  final ProductService _service = ProductService();

  final nomeController = TextEditingController();

  final tipoController = TextEditingController();

  final precoController = TextEditingController();

  bool isLoading = false;

  String? errorMessage;

  Future<void> saveProduct() async {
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

      await _service.createProduct(
        nome: nomeController.text.trim(),

        tipo: tipoController.text.trim(),

        precoVenda: preco,
      );

      if (!mounted) return;

      Navigator.pop(context, {
        'success': true,
        'message': 'Produto criado com sucesso.',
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
                        'Novo Produto',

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
                    hint: 'Ex.: Cabo USB Tipo C',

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
                    hint: 'Ex.: Electrónicos',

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
                    hint: 'Ex.: 2500',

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
                        onPressed: isLoading ? null : saveProduct,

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
                                'Criar Produto',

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
