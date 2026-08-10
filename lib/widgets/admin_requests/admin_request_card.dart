import 'package:flutter/material.dart';

import 'package:meu_app/core/enums/solicitation_status.dart';
import 'package:meu_app/services/admin_requests_service.dart';

class AdminRequestCard extends StatelessWidget {
  final AdminRequestListItem request;

  final VoidCallback? onShare;
  final VoidCallback? onChat;
  final VoidCallback? onEdit;
  final VoidCallback? onPartialLoad;
  final VoidCallback? onApprove;
  final VoidCallback? onReject;
  final VoidCallback? onDelete;
  final VoidCallback? onHistory;
  const AdminRequestCard({
    super.key,
    required this.request,
    this.onShare,
    this.onChat,
    this.onEdit,
    this.onPartialLoad,
    this.onApprove,
    this.onReject,
    this.onDelete,
    this.onHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          _header(),

          const Divider(height: 1),

          _body(),

          const Divider(height: 1),

          _actions(),
        ],
      ),
    );
  }

  //==========================================================
  // HEADER
  //==========================================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFF2563EB).withOpacity(.10),
            child: const Icon(Icons.person, color: Color(0xFF2563EB)),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  request.vendedorNome,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  request.tipo,
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ],
            ),
          ),

          _statusBadge(),
        ],
      ),
    );
  }

  //==========================================================
  // BODY
  //==========================================================

  Widget _body() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _infoRow(Icons.category, "Subtipo", request.subtipo),

          const SizedBox(height: 10),

          _infoRow(
            Icons.attach_money,
            "Valor",
            "${request.valor.toStringAsFixed(2)} Kz",
          ),

          const SizedBox(height: 10),

          _infoRow(
            Icons.calendar_today,
            "Data",
            "${request.createdAt.day}/${request.createdAt.month}/${request.createdAt.year}",
          ),
        ],
      ),
    );
  }

  //==========================================================
  // ACTIONS
  //==========================================================

  Widget _actions() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        runSpacing: 10,
        children: [
          _action(Icons.share, "Partilhar", Colors.blue, onShare),

          _action(Icons.chat_bubble_outline, "Chat", Colors.indigo, onChat),

          _action(Icons.edit_outlined, "Editar", Colors.orange, onEdit),

          _action(
            Icons.account_balance_wallet_outlined,
            "Carregar",
            Colors.deepPurple,
            onPartialLoad,
          ),

          _action(
            Icons.check_circle_outline,
            "Aprovar",
            Colors.green,
            () => onApprove?.call(),
          ),

          _action(Icons.cancel_outlined, "Rejeitar", Colors.red, onReject),

          _action(
            Icons.delete_outline,
            "Eliminar",
            Colors.grey.shade700,
            onDelete,
          ),
          _action(Icons.history, "Histórico", Colors.teal, onHistory),
        ],
      ),
    );
  }

  //==========================================================
  // STATUS
  //==========================================================

  Widget _statusBadge() {
    Color color;
    String text;

    final status = SolicitationStatus.fromValue(request.status);

    switch (status) {
      case SolicitationStatus.approved:
        color = const Color(0xFF10B981);
        text = "Aprovada";
        break;

      case SolicitationStatus.rejected:
        color = const Color(0xFFEF4444);
        text = "Rejeitada";
        break;

      case SolicitationStatus.partial:
        color = Colors.deepPurple;
        text = "Parcial";
        break;

      case SolicitationStatus.cancelled:
        color = Colors.grey;
        text = "Cancelada";
        break;

      case SolicitationStatus.deleted:
        color = Colors.black54;
        text = "Eliminada";
        break;

      default:
        color = const Color(0xFFF59E0B);
        text = "Pendente";
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }

  //==========================================================
  // INFO ROW
  //==========================================================

  Widget _infoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade700),

        const SizedBox(width: 8),

        Text("$title:", style: const TextStyle(fontWeight: FontWeight.w600)),

        const SizedBox(width: 6),

        Expanded(child: Text(value, textAlign: TextAlign.end)),
      ],
    );
  }

  //==========================================================
  // ACTION BUTTON
  //==========================================================

  Widget _action(
    IconData icon,
    String text,
    Color color,
    VoidCallback? onPressed,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onPressed,
      child: SizedBox(
        width: 82,
        child: Column(
          children: [
            Icon(icon, color: color),

            const SizedBox(height: 4),

            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
