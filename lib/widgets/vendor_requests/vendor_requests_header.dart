import 'package:flutter/material.dart';

class VendorRequestsHeader extends StatelessWidget {
  final int totalRequests;

  const VendorRequestsHeader({super.key, required this.totalRequests});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(20, 55, 20, 25),

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),

      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(12),

            onTap: () {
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

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  'Solicitações',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  '$totalRequests solicitações registadas',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),

          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),

              borderRadius: BorderRadius.circular(12),
            ),

            child: const Icon(
              Icons.assignment_outlined,
              color: Colors.white,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}
