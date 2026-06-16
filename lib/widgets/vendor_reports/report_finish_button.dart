import 'package:flutter/material.dart';

class ReportFinishButton extends StatefulWidget {
  final Future<void> Function() onSubmit;
  final bool isEditing;
  const ReportFinishButton({
    super.key,
    required this.onSubmit,
    this.isEditing = false,
  });

  @override
  State<ReportFinishButton> createState() => _ReportFinishButtonState();
}

class _ReportFinishButtonState extends State<ReportFinishButton> {
  bool isLoading = false;

  Future<void> submit() async {
    final confirm = await showDialog<bool>(
      context: context,

      builder: (_) => AlertDialog(
        title: Text(
          widget.isEditing ? 'Atualizar Relatório' : 'Finalizar Relatório',
        ),

        content: Text(
          widget.isEditing
              ? 'Pretende atualizar este relatório?'
              : 'Tem a certeza que pretende finalizar e enviar este relatório?',
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },

            child: const Text('Cancelar'),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, true);
            },

            child: const Text('Confirmar'),
          ),
        ],
      ),
    );

    if (confirm != true) {
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      await widget.onSubmit();
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,

      height: 58,

      child: ElevatedButton.icon(
        onPressed: isLoading ? null : submit,

        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2563EB),

          disabledBackgroundColor: const Color(0xFF93C5FD),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        icon: isLoading
            ? const SizedBox(
                width: 18,
                height: 18,

                child: CircularProgressIndicator(
                  strokeWidth: 2,

                  color: Colors.white,
                ),
              )
            : const Icon(Icons.check_circle, color: Colors.white),

        label: Text(
          isLoading
              ? 'A processar...'
              : widget.isEditing
              ? 'Atualizar Relatório'
              : 'Finalizar Relatório',
          style: const TextStyle(
            color: Colors.white,

            fontSize: 16,

            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
