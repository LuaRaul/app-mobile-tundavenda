import 'package:flutter/material.dart';

class VendorTile extends StatelessWidget {
  final Map<String, dynamic> vendor;

  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const VendorTile({
    super.key,
    required this.vendor,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: const Color(0xFFE9EEF5)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),

            blurRadius: 8,

            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Row(
        children: [
          // Avatar
          Container(
            width: 40,
            height: 40,

            decoration: BoxDecoration(
              color: const Color(0xFFEAF2FF),

              borderRadius: BorderRadius.circular(20),
            ),

            child: const Icon(
              Icons.person_outline,
              size: 22,

              color: Color(0xFF3B82F6),
            ),
          ),

          const SizedBox(width: 12),

          // Dados
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  vendor['nome']?.toString() ?? '',

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 16,

                    fontWeight: FontWeight.w600,

                    color: Color(0xFF1F2937),
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  vendor['email']?.toString() ?? '',

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 13,

                    color: Color(0xFF8A94A6),
                  ),
                ),
              ],
            ),
          ),

          Row(
            mainAxisSize: MainAxisSize.min,

            children: [
              // Editar
              InkWell(
                onTap: onEdit,

                borderRadius: BorderRadius.circular(20),

                child: Container(
                  width: 34,
                  height: 34,

                  alignment: Alignment.center,

                  child: const Icon(
                    Icons.edit_outlined,

                    size: 18,

                    color: Color(0xFF2563EB),
                  ),
                ),
              ),

              const SizedBox(width: 6),

              // Remover
              InkWell(
                onTap: onDelete,

                borderRadius: BorderRadius.circular(20),

                child: Container(
                  width: 34,
                  height: 34,

                  alignment: Alignment.center,

                  child: const Icon(
                    Icons.person_remove_alt_1_outlined,

                    size: 18,

                    color: Color(0xFFEF4444),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
