import 'package:flutter/material.dart';

import '../../services/product_service.dart';

import '../../widgets/products/product_tile.dart';
import '../../widgets/products/product_search_field.dart';

import 'create_product_dialog.dart';
import 'edit_product_dialog.dart';
import '../../widgets/products/product_actions.dart';
import '../../widgets/products/select_product_dialog.dart';
import 'product_vendor_assignment_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final ProductService _service = ProductService();

  final TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> products = [];

  List<Map<String, dynamic>> filteredProducts = [];

  List<String> tipos = [];

  String selectedTipo = '';

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> openProductVendorAssignment() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProductVendorAssignmentScreen()),
    );
  }

  Future<void> loadProducts() async {
    try {
      final data = await _service.getProducts();

      final productTypes = await _service.getProductTypes();

      if (!mounted) return;

      setState(() {
        products = data;

        filteredProducts = data;

        tipos = productTypes;

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  void filterProducts(String value) {
    final query = value.toLowerCase();

    setState(() {
      filteredProducts = products.where((product) {
        final nome = product['nome'].toString().toLowerCase();

        final tipo = product['tipo'].toString().toLowerCase();

        final matchSearch = nome.contains(query);

        final matchTipo = selectedTipo.isEmpty
            ? true
            : tipo == selectedTipo.toLowerCase();

        return matchSearch && matchTipo;
      }).toList();
    });
  }

  void showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),

            const SizedBox(width: 10),

            Expanded(child: Text(message)),
          ],
        ),

        backgroundColor: const Color(0xFF16A34A),

        behavior: SnackBarBehavior.floating,

        margin: const EdgeInsets.all(16),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> openCreateProduct() async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,

      barrierDismissible: false,

      builder: (_) => const CreateProductDialog(),
    );

    if (result != null) {
      await loadProducts();

      if (!mounted) return;

      showSuccess(result['message']);
    }
  }

  Future<void> openEditProduct(Map<String, dynamic> product) async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,

      barrierDismissible: false,

      builder: (_) => EditProductDialog(product: product),
    );

    if (result != null) {
      await loadProducts();

      if (!mounted) return;

      showSuccess(result['message']);
    }
  }

  Future<void> deleteProduct(int productId) async {
    final confirm = await showDialog<bool>(
      context: context,

      builder: (_) => AlertDialog(
        title: const Text('Eliminar Produto'),

        content: const Text('Pretende eliminar este produto?'),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },

            child: const Text('Cancelar'),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, true);
            },

            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirm != true) {
      return;
    }

    await _service.deleteProduct(productId);

    await loadProducts();

    if (!mounted) return;

    showSuccess('Produto eliminado com sucesso.');
  }

  /*Future<void> openEditProduct(Map<String, dynamic> product) async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder: (_) => EditProductDialog(product: product),
    );

    if (result != null) {
      await loadProducts();

      if (!mounted) return;

      showSuccess(result['message']);
    }
  }*/

  /*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,

              padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),

              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
                ),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),

                      const Expanded(
                        child: Text(
                          'Produtos',

                          textAlign: TextAlign.left,

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      const SizedBox(width: 48),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Padding(
                    padding: const EdgeInsets.only(left: 48),

                    child: Text(
                      '${products.length} produtos registados',

                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),

                child: Column(
                  children: [
                    // BOTÃO ADICIONAR
                    ProductActions(
                      onManageStock: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Módulo em desenvolvimento.'),
                          ),
                        );
                      },

                      onAddProduct: openCreateProduct,

                      onManageTypes: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Módulo em desenvolvimento.'),
                          ),
                        );
                      },

                      onProductsByVendor: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Módulo em desenvolvimento.'),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),

                    // CARD PESQUISA
                    Container(
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(16),

                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),

                      child: ProductSearchField(
                        controller: searchController,

                        tipos: tipos,

                        selectedTipo: selectedTipo,

                        onChanged: filterProducts,

                        onTipoChanged: (value) {
                          setState(() {
                            selectedTipo = value ?? '';

                            filterProducts(searchController.text);
                          });
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    // SELECIONAR TODOS
                    Row(
                      children: [
                        const Icon(
                          Icons.circle_outlined,
                          size: 18,
                          color: Color(0xFF2563EB),
                        ),

                        const SizedBox(width: 8),

                        Text(
                          'Selecionar todos (${filteredProducts.length})',

                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Expanded(
                      child: isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : filteredProducts.isEmpty
                          ? const Center(
                              child: Text('Nenhum produto encontrado.'),
                            )
                          : ListView.builder(
                              itemCount: filteredProducts.length,

                              itemBuilder: (context, index) {
                                final product = filteredProducts[index];

                                return ProductTile(
                                  product: product,

                                  onView: () {},

                                  onEdit: () {
                                    openEditProduct(product);
                                  },

                                  onDelete: () {
                                    deleteProduct(product['id']);
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }*/
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // HEADER
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,

                padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),

                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
                  ),

                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),

                        const Expanded(
                          child: Text(
                            'Produtos',

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.only(left: 48),

                      child: Text(
                        '${products.length} produtos registados',

                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // CONTEÚDO SUPERIOR
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(14),

                child: Column(
                  children: [
                    ProductActions(
                      onManageStock: () {},
                      onAddProduct: openCreateProduct,
                      onManageTypes: () {},
                      onProductsByVendor: openProductVendorAssignment,
                    ),

                    const SizedBox(height: 10),

                    Container(
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(16),

                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),

                      child: ProductSearchField(
                        controller: searchController,

                        tipos: tipos,

                        selectedTipo: selectedTipo,

                        onChanged: filterProducts,

                        onTipoChanged: (value) {
                          setState(() {
                            selectedTipo = value ?? '';

                            filterProducts(searchController.text);
                          });
                        },
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Icon(
                          Icons.circle_outlined,
                          size: 18,
                          color: Color(0xFF2563EB),
                        ),

                        const SizedBox(width: 8),

                        Text(
                          'Selecionar todos (${filteredProducts.length})',

                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // LISTA
            isLoading
                ? const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                : filteredProducts.isEmpty
                ? const SliverFillRemaining(
                    child: Center(child: Text('Nenhum produto encontrado.')),
                  )
                : SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),

                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final product = filteredProducts[index];

                        return ProductTile(
                          product: product,

                          onView: () {},

                          onEdit: () {
                            openEditProduct(product);
                          },

                          onDelete: () {
                            deleteProduct(product['id']);
                          },
                        );
                      }, childCount: filteredProducts.length),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
