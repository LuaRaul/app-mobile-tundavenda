import 'package:flutter/material.dart';

class ReportSearchField extends StatelessWidget {
  final TextEditingController controller;

  final ValueChanged<String> onChanged;

  const ReportSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: const Color(0xFFE5E7EB)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),

            blurRadius: 10,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: TextField(
        controller: controller,

        onChanged: onChanged,

        style: const TextStyle(fontSize: 15),

        decoration: InputDecoration(
          border: InputBorder.none,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),

          hintText: 'Pesquisar produto...',

          hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),

          prefixIcon: const Icon(Icons.search, color: Color(0xFF6B7280)),

          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    controller.clear();

                    onChanged('');
                  },

                  icon: const Icon(Icons.close, color: Color(0xFF6B7280)),
                )
              : null,
        ),
      ),
    );
  }
}
