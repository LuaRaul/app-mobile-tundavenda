import 'package:flutter/material.dart';

class RejectRequestResult {
  final String message;
  final String reason;

  const RejectRequestResult({required this.message, required this.reason});
}

class RejectRequestDialog extends StatefulWidget {
  const RejectRequestDialog({super.key});

  @override
  State<RejectRequestDialog> createState() => _RejectRequestDialogState();
}

class _RejectRequestDialogState extends State<RejectRequestDialog> {
  final _formKey = GlobalKey<FormState>();

  final _messageController = TextEditingController();

  final _reasonController = TextEditingController();

  static const _maxLength = 500;

  @override
  void dispose() {
    _messageController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.pop(
      context,
      RejectRequestResult(
        message: _messageController.text.trim(),
        reason: _reasonController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),

      child: Padding(
        padding: const EdgeInsets.all(24),

        child: Form(
          key: _formKey,

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Row(
                  children: [
                    Icon(Icons.cancel, color: Color(0xFFEF4444)),

                    SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        'Rejeitar Solicitação',

                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                const Text(
                  'Motivo da rejeição',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _reasonController,

                  maxLines: 3,

                  decoration: InputDecoration(
                    hintText: 'Informe o motivo da rejeição',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Informe o motivo.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  'Mensagem ao vendedor',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _messageController,

                  maxLength: _maxLength,

                  minLines: 5,

                  maxLines: 8,

                  decoration: InputDecoration(
                    hintText: 'Mensagem enviada ao vendedor',

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Informe a mensagem.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: const Text('Cancelar'),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _confirm,

                        icon: const Icon(Icons.close),

                        label: const Text('Rejeitar'),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEF4444),

                          foregroundColor: Colors.white,

                          minimumSize: const Size.fromHeight(48),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
