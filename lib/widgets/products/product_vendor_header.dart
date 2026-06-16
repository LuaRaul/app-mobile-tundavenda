import 'package:flutter/material.dart';

class ProductVendorHeader extends StatelessWidget {
  const ProductVendorHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 20),

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
        ),

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },

                borderRadius: BorderRadius.circular(12),

                child: const Padding(
                  padding: EdgeInsets.all(8),

                  child: Icon(Icons.arrow_back, color: Colors.white, size: 28),
                ),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Text(
                  'Produtos',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          const Padding(
            padding: EdgeInsets.only(left: 48),

            child: Text(
              'Atribuição por vendedor',

              style: TextStyle(color: Colors.white70, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}
