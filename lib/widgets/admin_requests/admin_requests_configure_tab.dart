import 'package:flutter/material.dart';
import 'package:meu_app/core/di/service_locator.dart';

import '../../services/admin_requests_service.dart';

class AdminRequestsConfigureTab extends StatefulWidget {
  const AdminRequestsConfigureTab({super.key});

  @override
  State<AdminRequestsConfigureTab> createState() =>
      _AdminRequestsConfigureTabState();
}

class _AdminRequestsConfigureTabState extends State<AdminRequestsConfigureTab> {
  final AdminRequestsService _service = locator<AdminRequestsService>();
  Future<List<dynamic>>? _typesFuture;

  @override
  void initState() {
    super.initState();

    _initialize();
  }

  Future<void> _initialize() async {
    await _service.seedDefaultTypes();

    if (!mounted) return;

    setState(() {
      _typesFuture = _service.getTypes();
    });
  }

  Future<void> _refresh() async {
    if (!mounted) return;

    setState(() {
      _typesFuture = _service.getTypes();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_typesFuture == null) {
      return const Padding(
        padding: EdgeInsets.all(30),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return FutureBuilder<List<dynamic>>(
      future: _typesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(30),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final types = snapshot.data ?? [];

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildNewTypeButton(),

              const SizedBox(height: 20),

              if (types.isEmpty) _emptyState(),

              ...types.map((type) => _buildTypeCard(type)).toList(),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNewTypeButton() {
    return Container(
      width: double.infinity,
      height: 58,

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
        ),

        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(.20),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius: BorderRadius.circular(18),

          onTap: _createType,

          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Icon(Icons.add_circle_outline, color: Colors.white),

              SizedBox(width: 10),

              Text(
                'Novo Tipo',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeCard(dynamic type) {
    return FutureBuilder<List<dynamic>>(
      future: _service.getSubtypes(type.id),

      builder: (context, snapshot) {
        final subtypes = snapshot.data ?? [];

        return Container(
          margin: const EdgeInsets.only(bottom: 16),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(20),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),

          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),

            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),

            leading: Container(
              width: 50,
              height: 50,

              decoration: BoxDecoration(
                color: const Color(0xFFDBEAFE),

                borderRadius: BorderRadius.circular(14),
              ),

              child: const Icon(
                Icons.category_outlined,
                color: Color(0xFF2563EB),
              ),
            ),

            title: Text(
              type.nome,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            subtitle: Text(
              '${subtypes.length} subtipos',
              style: TextStyle(color: Colors.grey.shade600),
            ),

            children: [
              if (subtypes.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: const Text('Nenhum subtipo cadastrado'),
                ),

              if (subtypes.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,

                  children: subtypes.map<Widget>((subtype) {
                    return Chip(
                      label: Text(subtype.nome),

                      backgroundColor: const Color(0xFFF3F4F6),

                      deleteIcon: const Icon(Icons.close, size: 18),

                      onDeleted: () {
                        _deleteSubtype(subtype.id);
                      },
                    );
                  }).toList(),
                ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _createSubtype(type.id);
                      },

                      icon: const Icon(Icons.add),

                      label: const Text('Subtipo'),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _deleteType(type.id);
                      },

                      icon: const Icon(Icons.delete_outline, color: Colors.red),

                      label: const Text('Eliminar'),
                    ),
                  ),
                ],
              ),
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
          Icon(Icons.settings_outlined, size: 80, color: Colors.grey),

          SizedBox(height: 12),

          Text(
            'Nenhum tipo cadastrado',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Future<void> _createType() async {
    // manter o teu código actual
  }

  Future<void> _createSubtype(int typeId) async {
    // manter o teu código actual
  }

  Future<void> _deleteType(int id) async {
    await _service.deleteType(id);

    await _refresh();
  }

  Future<void> _deleteSubtype(int id) async {
    await _service.deleteSubtype(id);

    await _refresh();
  }
}
