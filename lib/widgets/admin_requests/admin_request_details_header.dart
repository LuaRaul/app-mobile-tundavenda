import 'package:flutter/material.dart';

class AdminRequestDetailsHeader extends StatelessWidget {
  final int requestId;

  final String status;

  final String vendedorNome;

  const AdminRequestDetailsHeader({
    super.key,
    required this.requestId,
    required this.status,
    required this.vendedorNome,
  });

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
              Navigator.pop(context, true);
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
                  'Detalhes da Solicitação',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  '$vendedorNome • #$requestId',

                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),

                const SizedBox(height: 10),

                _buildStatusChip(),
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
              Icons.request_quote_outlined,
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip() {
    Color color;
    String text;

    switch (status) {
      case 2:
        color = const Color(0xFF10B981);

        text = 'APROVADA';
        break;

      case 3:
        color = const Color(0xFFEF4444);

        text = 'REJEITADA';
        break;

      default:
        color = const Color(0xFFF59E0B);

        text = 'PENDENTE';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.18),

        borderRadius: BorderRadius.circular(30),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Container(
            width: 8,
            height: 8,

            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),

          const SizedBox(width: 6),

          Text(
            text,

            style: const TextStyle(
              color: Colors.white,

              fontWeight: FontWeight.bold,

              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
