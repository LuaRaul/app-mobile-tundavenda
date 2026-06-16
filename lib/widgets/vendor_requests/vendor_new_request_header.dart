import 'package:flutter/material.dart';

class VendorNewRequestHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const VendorNewRequestHeader({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(20, 55, 20, 30),

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
        ),

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          InkWell(
            borderRadius: BorderRadius.circular(12),

            onTap:
                onBack ??
                () {
                  Navigator.pop(context);
                },

            child: Container(
              width: 42,
              height: 42,

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.15),

                borderRadius: BorderRadius.circular(12),
              ),

              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),

          const SizedBox(width: 14),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Nova Solicitação',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 6),

                Text(
                  'Envie um pedido ao gestor para aprovação.',

                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: 46,
            height: 46,

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),

              borderRadius: BorderRadius.circular(14),
            ),

            child: const Icon(
              Icons.assignment_add,
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
