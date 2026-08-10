import 'package:flutter/material.dart';
import 'package:meu_app/core/di/service_locator.dart';

import '../../db/app_database.dart';
import '../../services/admin_requests_service.dart';

class AdminRequestsPermissionsTab extends StatefulWidget {
  const AdminRequestsPermissionsTab({super.key});

  @override
  State<AdminRequestsPermissionsTab> createState() =>
      _AdminRequestsPermissionsTabState();
}

class _AdminRequestsPermissionsTabState
    extends State<AdminRequestsPermissionsTab> {
  final AdminRequestsService _service = locator<AdminRequestsService>();
  late Future<List<User>> _vendorsFuture;

  User? selectedVendor;

  final Set<int> expandedTypes = {};

  @override
  void initState() {
    super.initState();

    _vendorsFuture = _service.getVendors();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<User>>(
      future: _vendorsFuture,
      builder: (context, vendorSnapshot) {
        if (vendorSnapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(30),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final vendors = vendorSnapshot.data ?? [];

        if (vendors.isEmpty) {
          return _emptyState();
        }

        selectedVendor ??= vendors.first;

        return FutureBuilder<List<SolicitationType>>(
          future: _service.getTypes(),
          builder: (context, typeSnapshot) {
            if (typeSnapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(30),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            final types = typeSnapshot.data ?? [];

            return FutureBuilder<List<SolicitationPermission>>(
              future: _service.getVendorPermissions(selectedVendor!.id),
              builder: (context, permissionSnapshot) {
                final permissions = permissionSnapshot.data ?? [];

                return Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      _buildVendorSelector(vendors),

                      const SizedBox(height: 16),

                      if (types.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(30),
                          child: Text('Nenhum tipo configurado'),
                        ),

                      ...types.map((type) => _buildTypeCard(type, permissions)),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildVendorSelector(List<User> vendors) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: DropdownButtonFormField<User>(
        value: selectedVendor,

        decoration: const InputDecoration(
          labelText: 'Selecionar vendedor',
          prefixIcon: Icon(Icons.person_outline),
          border: OutlineInputBorder(),
        ),

        items: vendors.map((vendor) {
          return DropdownMenuItem<User>(
            value: vendor,
            child: Text(vendor.nome),
          );
        }).toList(),

        onChanged: (vendor) {
          if (vendor == null) return;

          setState(() {
            selectedVendor = vendor;
          });

          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                backgroundColor: const Color(0xFF2563EB),
                behavior: SnackBarBehavior.floating,
                content: Text('Vendedor selecionado: ${vendor.nome}'),
              ),
            );
        },
      ),
    );
  }

  Widget _buildTypeCard(
    SolicitationType type,
    List<SolicitationPermission> permissions,
  ) {
    return FutureBuilder<List<SolicitationSubtype>>(
      future: _service.getSubtypes(type.id),

      builder: (context, snapshot) {
        final subtypes = snapshot.data ?? [];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),

          child: ExpansionTile(
            key: PageStorageKey('type_${type.id}'),

            initiallyExpanded: expandedTypes.contains(type.id),

            onExpansionChanged: (expanded) {
              setState(() {
                if (expanded) {
                  expandedTypes.add(type.id);
                } else {
                  expandedTypes.remove(type.id);
                }
              });

              if (expanded) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      backgroundColor: const Color(0xFF2563EB),
                      behavior: SnackBarBehavior.floating,
                      content: Text('Configurar permissões de ${type.nome}'),
                    ),
                  );
              }
            },

            leading: CircleAvatar(
              backgroundColor: const Color(0xFFDBEAFE),
              child: Icon(
                Icons.category_outlined,
                color: const Color(0xFF2563EB),
              ),
            ),

            title: Text(
              type.nome,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            subtitle: Text('${subtypes.length} subtipos disponíveis'),

            children: [
              if (subtypes.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),

                  child: Text('Nenhum subtipo cadastrado'),
                ),

              ...subtypes.map((subtype) {
                bool allowed = permissions.any(
                  (p) => p.subtypeId == subtype.id && p.permitido,
                );

                bool saving = false;

                return StatefulBuilder(
                  builder: (context, localSetState) {
                    return CheckboxListTile(
                      value: allowed,

                      activeColor: const Color(0xFF10B981),

                      secondary: Icon(
                        allowed ? Icons.verified_outlined : Icons.lock_outline,
                        color: allowed ? const Color(0xFF10B981) : Colors.grey,
                      ),

                      title: Text(
                        subtype.nome,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),

                      subtitle: saving
                          ? const Text(
                              'A guardar...',
                              style: TextStyle(color: Color(0xFF2563EB)),
                            )
                          : Text(allowed ? 'Autorizado' : 'Bloqueado'),

                      controlAffinity: ListTileControlAffinity.trailing,

                      onChanged: saving
                          ? null
                          : (value) async {
                              final newValue = value ?? false;

                              localSetState(() {
                                saving = true;
                              });

                              await _service.savePermission(
                                vendorId: selectedVendor!.id,
                                typeId: type.id,
                                subtypeId: subtype.id,
                                allowed: newValue,
                              );

                              localSetState(() {
                                allowed = newValue;
                                saving = false;
                              });

                              if (!mounted) return;

                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    backgroundColor: newValue
                                        ? const Color(0xFF10B981)
                                        : const Color(0xFFF59E0B),
                                    content: Text(
                                      newValue
                                          ? '${subtype.nome} autorizado para ${selectedVendor!.nome}'
                                          : '${subtype.nome} removido para ${selectedVendor!.nome}',
                                    ),
                                  ),
                                );
                            },
                    );
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _emptyState() {
    return Container(
      padding: const EdgeInsets.all(40),

      child: const Column(
        children: [
          Icon(Icons.people_outline, size: 70, color: Colors.grey),

          SizedBox(height: 12),

          Text('Nenhum vendedor encontrado'),
        ],
      ),
    );
  }
}
