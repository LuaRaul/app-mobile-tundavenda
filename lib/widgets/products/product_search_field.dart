import 'package:flutter/material.dart';

class ProductSearchField extends StatelessWidget {
  final TextEditingController controller;

  final List<String> tipos;

  final String? selectedTipo;

  final Function(String)? onChanged;

  final Function(String?)? onTipoChanged;

  const ProductSearchField({
    super.key,
    required this.controller,
    required this.tipos,
    required this.selectedTipo,
    this.onChanged,
    this.onTipoChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // PESQUISA
        Container(
          height: 50,

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(14),

            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),

          child: TextField(
            controller: controller,

            onChanged: onChanged,

            style: const TextStyle(fontSize: 14),

            decoration: const InputDecoration(
              border: InputBorder.none,

              contentPadding: EdgeInsets.symmetric(vertical: 14),

              prefixIcon: Icon(
                Icons.search,

                size: 20,

                color: Color(0xFF9CA3AF),
              ),

              hintText: 'Pesquisar produto...',

              hintStyle: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
            ),
          ),
        ),

        const SizedBox(height: 10),

        // FILTRO TIPO
        Container(
          height: 50,

          padding: const EdgeInsets.symmetric(horizontal: 14),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(14),

            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),

          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedTipo == '' ? null : selectedTipo,

              isExpanded: true,

              hint: const Text(
                'Todos os tipos',

                style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
              ),

              icon: const Icon(
                Icons.keyboard_arrow_down,

                color: Color(0xFF6B7280),
              ),

              items: tipos.map((tipo) {
                return DropdownMenuItem(
                  value: tipo,

                  child: Text(tipo, style: const TextStyle(fontSize: 14)),
                );
              }).toList(),

              onChanged: onTipoChanged,
            ),
          ),
        ),
      ],
    );
  }
}
