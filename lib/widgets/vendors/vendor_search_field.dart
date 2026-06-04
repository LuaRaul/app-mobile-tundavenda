import 'package:flutter/material.dart';

class VendorSearchField extends StatelessWidget {
  final TextEditingController controller;
  final Function(String)? onChanged;

  const VendorSearchField({
    super.key,
    required this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,

      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FB),

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: const Color(0xFFE5EAF2)),
      ),

      child: TextField(
        controller: controller,

        onChanged: onChanged,

        style: const TextStyle(fontSize: 15, color: Color(0xFF1F2937)),

        decoration: const InputDecoration(
          hintText: 'Pesquisar vendedor...',

          hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),

          prefixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF), size: 22),

          border: InputBorder.none,

          enabledBorder: InputBorder.none,

          focusedBorder: InputBorder.none,

          contentPadding: EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
