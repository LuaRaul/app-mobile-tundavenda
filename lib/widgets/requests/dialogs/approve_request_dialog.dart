import 'package:flutter/material.dart';

class ApproveRequestResult {
  final String message;

  const ApproveRequestResult({required this.message});
}

class ApproveRequestDialog extends StatefulWidget {
  const ApproveRequestDialog({super.key});

  @override
  State<ApproveRequestDialog> createState() => _ApproveRequestDialogState();
}

class _ApproveRequestDialogState extends State<ApproveRequestDialog> {
  final _formKey = GlobalKey<FormState>();

  final _messageController = TextEditingController();

  static const int _maxLength = 500;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _approve() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.pop(
      context,
      ApproveRequestResult(message: _messageController.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(20),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),

      child: Padding(
        padding: const EdgeInsets.all(24),

        child: Form(
          key: _formKey,

          child: Column(
            mainAxisSize: MainAxisSize.min,

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Row(
                children: [
                  Icon(Icons.check_circle, color: Color(0xFF10B981)),

                  SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      'Aprovar Solicitação',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Mensagem ao vendedor',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: _messageController,

                autofocus: true,

                maxLength: _maxLength,

                minLines: 5,

                maxLines: 8,

                decoration: InputDecoration(
                  hintText:
                      'Escreva a resposta que será enviada ao vendedor...',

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

              const SizedBox(height: 20),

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
                      onPressed: _approve,

                      icon: const Icon(Icons.check),

                      label: const Text('Aprovar'),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),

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
    );
  }
}
