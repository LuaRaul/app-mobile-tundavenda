import 'package:flutter/material.dart';

import '../../services/auth_service.dart';

import '../../widgets/vendors/vendor_header.dart';
import '../../widgets/vendors/vendor_search_field.dart';
import '../../widgets/vendors/vendor_info_card.dart';
import '../../widgets/vendors/vendor_tile.dart';

import 'create_vendor_dialog.dart';
import 'edit_vendor_dialog.dart';

class VendorsScreen extends StatefulWidget {
  const VendorsScreen({super.key});

  @override
  State<VendorsScreen> createState() => _VendorsScreenState();
}

class _VendorsScreenState extends State<VendorsScreen> {
  final AuthService _auth = AuthService();

  final TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> vendors = [];

  List<Map<String, dynamic>> filteredVendors = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadVendors();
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

        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> loadVendors() async {
    try {
      final data = await _auth.getVendedores();

      if (!mounted) return;

      setState(() {
        vendors = data;

        filteredVendors = data;

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  void filterVendors(String value) {
    final query = value.toLowerCase();

    setState(() {
      filteredVendors = vendors.where((vendor) {
        final nome = vendor['nome'].toString().toLowerCase();

        final email = vendor['email'].toString().toLowerCase();

        return nome.contains(query) || email.contains(query);
      }).toList();
    });
  }

  Future<void> openCreateVendor() async {
    final result = await showDialog<bool>(
      context: context,

      barrierDismissible: false,

      builder: (_) => const CreateVendorDialog(),
    );

    if (result == true) {
      loadVendors();
    }
  }

  Future<void> openEditVendor(Map<String, dynamic> vendor) async {
    final result = await showDialog<bool>(
      context: context,

      barrierDismissible: false,

      builder: (_) => EditVendorDialog(vendor: vendor),
    );

    if (result == true) {
      loadVendors();
    }
  }

  Future<void> deleteVendor(int vendorId) async {
    final confirm = await showDialog<bool>(
      context: context,

      builder: (_) {
        return AlertDialog(
          title: const Text('Eliminar vendedor'),

          content: const Text('Pretende realmente eliminar este vendedor?'),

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
        );
      },
    );

    if (confirm != true) {
      return;
    }

    await _auth.deleteUser(vendorId);

    loadVendors();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),

      body: Column(
        children: [
          VendorHeader(totalVendedores: filteredVendors.length),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,

                    height: 58,

                    child: ElevatedButton.icon(
                      onPressed: openCreateVendor,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D5BFF),

                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      icon: const Icon(
                        Icons.person_add_alt_1,
                        color: Colors.white,
                      ),

                      label: const Text(
                        'Adicionar Vendedor',

                        style: TextStyle(
                          color: Colors.white,

                          fontSize: 15,

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  VendorSearchField(
                    controller: searchController,

                    onChanged: filterVendors,
                  ),

                  const SizedBox(height: 16),

                  const VendorInfoCard(),

                  const SizedBox(height: 16),

                  Expanded(
                    child: isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : filteredVendors.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [
                                Icon(
                                  Icons.people_outline,
                                  size: 70,
                                  color: Colors.grey.shade400,
                                ),

                                const SizedBox(height: 12),

                                Text(
                                  'Nenhum vendedor encontrado',

                                  style: TextStyle(
                                    color: Colors.grey.shade600,

                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: filteredVendors.length,

                            itemBuilder: (context, index) {
                              final vendor = filteredVendors[index];

                              return VendorTile(
                                vendor: vendor,

                                onEdit: () {
                                  openEditVendor(vendor);
                                },

                                onDelete: () {
                                  deleteVendor(vendor['id']);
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
    );
  }
}
