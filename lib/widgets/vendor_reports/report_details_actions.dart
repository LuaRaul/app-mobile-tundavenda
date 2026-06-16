import 'package:flutter/material.dart';

class ReportDetailsActions extends StatelessWidget {
  final VoidCallback onPdf;
  final VoidCallback onWhatsapp;
  final VoidCallback onEdit;
  final VoidCallback onHistory;
  final VoidCallback onDelete;
  final int status;
  final bool showAdminActions;

  final VoidCallback? onValidate;
  final VoidCallback? onReject;

  const ReportDetailsActions({
    super.key,
    required this.onPdf,
    required this.onWhatsapp,
    required this.onEdit,
    required this.onHistory,
    required this.onDelete,
    this.showAdminActions = false,
    this.onValidate,
    this.onReject,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Ações do Relatório',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 16),

        /// ADMIN
        if (showAdminActions) ...[
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: status == 2 ? null : onValidate,
                    icon: const Icon(Icons.verified_outlined),

                    label: const Text('Validar'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF22C55E),

                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: SizedBox(
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: status == 3 ? null : onReject,

                    icon: const Icon(Icons.close),

                    label: const Text('Rejeitar'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDC2626),

                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
        ],

        /// PDF + WHATSAPP
        Row(
          children: [
            Expanded(
              child: _actionButton(
                icon: Icons.picture_as_pdf_outlined,
                label: 'PDF',
                color: const Color(0xFFDC2626),
                onTap: onPdf,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _actionButton(
                icon: Icons.share_outlined,
                label: 'WhatsApp',
                color: const Color(0xFF16A34A),
                onTap: onWhatsapp,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _actionButton(
                icon: Icons.edit_outlined,
                label: 'Editar',
                color: const Color(0xFF2563EB),
                onTap: onEdit,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _actionButton(
                icon: Icons.history,
                label: 'Histórico',
                color: const Color(0xFFF59E0B),
                onTap: onHistory,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _actionButton(
                icon: Icons.delete_outline,
                label: 'Eliminar',
                color: const Color(0xFFDC2626),
                onTap: onDelete,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 64,

      child: OutlinedButton(
        onPressed: onTap,

        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, color: color, size: 22),

            const SizedBox(height: 6),

            Text(
              label,

              maxLines: 1,

              overflow: TextOverflow.ellipsis,

              style: TextStyle(color: color, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
