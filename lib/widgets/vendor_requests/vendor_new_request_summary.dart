import 'package:flutter/material.dart';

import '../../db/app_database.dart';
import 'vendor_new_request_card.dart';

class VendorNewRequestSummary extends StatelessWidget {
  final SolicitationType? selectedType;
  final SolicitationSubtype? selectedSubtype;
  final String amount;

  const VendorNewRequestSummary({
    super.key,
    required this.selectedType,
    required this.selectedSubtype,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    final hasData =
        selectedType != null ||
        selectedSubtype != null ||
        amount.trim().isNotEmpty;

    if (!hasData) {
      return const SizedBox.shrink();
    }

    return VendorNewRequestCard(
      title: 'Resumo da Solicitação',
      subtitle: 'Verifique as informações antes de enviar',

      icon: Icons.fact_check_outlined,

      child: Column(
        children: [
          _infoRow(
            icon: Icons.category_outlined,
            label: 'Tipo',
            value: selectedType?.nome ?? '-',
          ),

          const SizedBox(height: 14),

          _divider(),

          const SizedBox(height: 14),

          _infoRow(
            icon: Icons.view_list_outlined,
            label: 'Subtipo',
            value: selectedSubtype?.nome ?? '-',
          ),

          const SizedBox(height: 14),

          _divider(),

          const SizedBox(height: 14),

          _infoRow(
            icon: Icons.payments_outlined,
            label: 'Valor',
            value: amount.trim().isEmpty ? '-' : '$amount Kz',
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: const Color(0xFF2563EB).withOpacity(.08),

              borderRadius: BorderRadius.circular(14),
            ),

            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Color(0xFF2563EB), size: 18),

                SizedBox(width: 10),

                Expanded(
                  child: Text(
                    'Confirme os dados antes de enviar a solicitação.',

                    style: TextStyle(
                      color: Color(0xFF2563EB),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(height: 1, color: const Color(0xFFF1F5F9));
  }

  Widget _infoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,

          decoration: BoxDecoration(
            color: const Color(0xFF2563EB).withOpacity(.08),

            borderRadius: BorderRadius.circular(10),
          ),

          child: Icon(icon, color: const Color(0xFF2563EB), size: 20),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                label,

                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),

              const SizedBox(height: 2),

              Text(
                value,

                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
