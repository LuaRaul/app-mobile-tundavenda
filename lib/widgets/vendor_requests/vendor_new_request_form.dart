import 'package:flutter/material.dart';

import '../../db/app_database.dart';
import 'vendor_new_request_card.dart';

class VendorNewRequestForm extends StatelessWidget {
  final List<SolicitationType> types;
  final List<SolicitationSubtype> subtypes;

  final SolicitationType? selectedType;
  final SolicitationSubtype? selectedSubtype;

  final TextEditingController amountController;
  final TextEditingController observationController;

  final ValueChanged<SolicitationType?> onTypeChanged;
  final ValueChanged<SolicitationSubtype?> onSubtypeChanged;

  const VendorNewRequestForm({
    super.key,
    required this.types,
    required this.subtypes,
    required this.selectedType,
    required this.selectedSubtype,
    required this.amountController,
    required this.observationController,
    required this.onTypeChanged,
    required this.onSubtypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VendorNewRequestCard(
          title: 'Informações da Solicitação',
          subtitle: 'Selecione o tipo e subtipo',

          icon: Icons.category_outlined,

          child: Column(
            children: [
              DropdownButtonFormField<SolicitationType>(
                value: selectedType,

                isExpanded: true,

                decoration: _inputDecoration(
                  label: 'Tipo',
                  icon: Icons.widgets_outlined,
                ),

                items: types.map((type) {
                  return DropdownMenuItem(value: type, child: Text(type.nome));
                }).toList(),

                onChanged: onTypeChanged,
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<SolicitationSubtype>(
                value: selectedSubtype,

                isExpanded: true,

                decoration: _inputDecoration(
                  label: 'Subtipo',
                  icon: Icons.view_list_outlined,
                ),

                items: subtypes.map((subtype) {
                  return DropdownMenuItem(
                    value: subtype,
                    child: Text(subtype.nome),
                  );
                }).toList(),

                onChanged: subtypes.isEmpty ? null : onSubtypeChanged,
              ),

              if (selectedType != null)
                Container(
                  margin: const EdgeInsets.only(top: 12),

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withOpacity(.08),

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Color(0xFF10B981),
                        size: 18,
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: Text(
                          'Tipo selecionado: ${selectedType!.nome}',

                          style: const TextStyle(
                            color: Color(0xFF10B981),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),

        VendorNewRequestCard(
          title: 'Dados Financeiros',
          subtitle: 'Informe o valor solicitado',

          icon: Icons.payments_outlined,

          child: TextFormField(
            controller: amountController,

            keyboardType: const TextInputType.numberWithOptions(decimal: true),

            decoration: _inputDecoration(
              label: 'Valor (Kz)',
              icon: Icons.attach_money,
            ),
          ),
        ),

        VendorNewRequestCard(
          title: 'Observação',
          subtitle: 'Informação complementar',

          icon: Icons.notes_outlined,

          child: TextFormField(
            controller: observationController,

            maxLines: 5,

            decoration: _inputDecoration(
              label: 'Observação',
              icon: Icons.edit_note_outlined,
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,

      prefixIcon: Icon(icon),

      filled: true,

      fillColor: const Color(0xFFF8FAFC),

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),

        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),

        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),

        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 2),
      ),
    );
  }
}
