import 'package:flutter/material.dart';
import 'package:meu_app/screens/main/main_screen.dart';
import 'package:meu_app/services/product_service.dart';
import 'package:meu_app/widgets/navigation/app_bottom_navigation.dart';
import 'package:meu_app/widgets/products/product_vendor_filters.dart';
import 'package:meu_app/widgets/products/product_vendor_header.dart';
import 'package:meu_app/widgets/products/product_vendor_products_list.dart';
import 'package:meu_app/widgets/products/product_vendor_selected_info.dart';

import '../../db/app_database.dart';
import '../../services/database_service.dart';
import '../../services/product_vendor_service.dart';
import '../../widgets/products/product_vendor_selector.dart';

class ProductVendorAssignmentScreen extends StatefulWidget {
  const ProductVendorAssignmentScreen({super.key});

  @override
  State<ProductVendorAssignmentScreen> createState() =>
      _ProductVendorAssignmentScreenState();
}

class _ProductVendorAssignmentScreenState
    extends State<ProductVendorAssignmentScreen> {
  int currentIndex = 1;

  final DatabaseService _databaseService = DatabaseService.instance;

  final ProductVendorService _productVendorService = ProductVendorService();

  bool isLoading = true;

  bool isSaving = false;

  List<User> vendedores = [];

  List<Map<String, dynamic>> allProducts = [];

  List<Map<String, dynamic>> filteredProducts = [];

  User? selectedVendor;

  String selectedType = 'Todos';

  final Set<int> selectedProducts = {};
  final ProductService _productService = ProductService();
  void changeTab(int index) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => MainScreen(initialIndex: index)),
      (route) => false,
    );
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    try {
      final db = await _databaseService.database;

      vendedores = await db.getVendedores();

      allProducts = await _productService.getProducts();

      filteredProducts = List.from(allProducts);

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint('ERRO LOAD DATA => $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  void filterProducts() {
    if (selectedType == 'Todos') {
      filteredProducts = List.from(allProducts);
    } else {
      filteredProducts = allProducts.where((p) {
        return p['tipo'].toString().toLowerCase() == selectedType.toLowerCase();
      }).toList();
    }

    setState(() {});
  }

  Future<void> selectVendor(User vendedor) async {
    final productIds = await _productVendorService.getVendorProductIds(
      vendedor.id,
    );

    setState(() {
      selectedVendor = vendedor;

      selectedProducts.clear();

      selectedProducts.addAll(productIds);
    });
  }

  Future<void> saveAssignments() async {
    if (selectedVendor == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Selecione um vendedor.')));

      return;
    }

    try {
      setState(() {
        isSaving = true;
      });

      final currentProducts = await _productVendorService.getVendorProductIds(
        selectedVendor!.id,
      );

      for (final productId in currentProducts) {
        if (!selectedProducts.contains(productId)) {
          await _productVendorService.removeProductFromVendor(
            productId: productId,
            vendedorId: selectedVendor!.id,
          );
        }
      }

      for (final productId in selectedProducts) {
        await _productVendorService.assignProductToVendor(
          productId: productId,
          vendedorId: selectedVendor!.id,
        );
      }

      if (!mounted) return;
      await showSuccessDialog();
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const ProductVendorHeader(),

                          ProductVendorSelector(
                            vendedores: vendedores,
                            selectedVendor: selectedVendor,
                            onVendorChanged: (vendor) {
                              if (vendor != null) {
                                selectVendor(vendor);
                              }
                            },
                          ),

                          ProductVendorSelectedInfo(
                            selectedVendor: selectedVendor,
                            selectedProductsCount: selectedProducts.length,
                          ),
                          ProductVendorFilters(
                            selectedType: selectedType,
                            totalProducts: filteredProducts.length,
                            selectedCount: selectedProducts.length,
                            onTypeChanged: (value) {
                              if (value == null) return;

                              setState(() {
                                selectedType = value;
                              });

                              filterProducts();
                            },
                            onSelectAllChanged: (value) {
                              setState(() {
                                if (value == true) {
                                  selectedProducts.addAll(
                                    filteredProducts.map((e) => e['id'] as int),
                                  );
                                } else {
                                  selectedProducts.clear();
                                }
                              });
                            },
                          ),
                          ProductVendorProductsList(
                            products: filteredProducts,

                            selectedProducts: selectedProducts,

                            onChanged: (productId, checked) {
                              setState(() {
                                if (checked) {
                                  selectedProducts.add(productId);
                                } else {
                                  selectedProducts.remove(productId);
                                }
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: isSaving ? null : saveAssignments,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),

                            foregroundColor: Colors.white,

                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),

                          child: isSaving
                              ? const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    ),

                                    SizedBox(width: 12),

                                    Text('Guardando...'),
                                  ],
                                )
                              : const Text('Guardar'),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: currentIndex,
        onTap: changeTab,
      ),
    );
  }

  Future<void> showSuccessDialog() async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              const CircleAvatar(
                radius: 35,
                backgroundColor: Color(0xFFD1FAE5),

                child: Icon(Icons.check, color: Color(0xFF059669), size: 40),
              ),

              const SizedBox(height: 20),

              const Text(
                'Atribuição Concluída',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                'Os produtos foram atribuídos com sucesso ao vendedor.',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: const Text('OK'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
