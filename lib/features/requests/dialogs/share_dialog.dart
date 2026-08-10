import 'package:flutter/material.dart';

import 'package:meu_app/core/enums/share_channel.dart';
import 'package:meu_app/core/enums/share_session.dart';

class ShareDialogResult {
  final ShareChannel channel;
  final String? recipient;

  const ShareDialogResult({required this.channel, this.recipient});
}

class ShareDialog extends StatefulWidget {
  final ShareSession session;

  const ShareDialog({super.key, required this.session});

  @override
  State<ShareDialog> createState() => _ShareDialogState();
}

class _ShareDialogState extends State<ShareDialog> {
  late ShareChannel _channel;

  final _recipientController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _channel = widget.session.channel;

    _recipientController.text = widget.session.recipient ?? '';
  }

  @override
  void dispose() {
    _recipientController.dispose();

    super.dispose();
  }

  bool get _showRecipient {
    switch (_channel) {
      case ShareChannel.sms:
      case ShareChannel.email:
      case ShareChannel.teams:
        return true;

      default:
        return false;
    }
  }

  String get _recipientLabel {
    switch (_channel) {
      case ShareChannel.sms:
        return "Número";

      case ShareChannel.email:
        return "Email";

      case ShareChannel.teams:
        return "Utilizador";

      default:
        return "";
    }
  }

  IconData _icon(ShareChannel channel) {
    switch (channel) {
      case ShareChannel.whatsapp:
        return Icons.chat;

      case ShareChannel.sms:
        return Icons.sms;

      case ShareChannel.email:
        return Icons.email_outlined;

      case ShareChannel.teams:
        return Icons.groups_outlined;

      case ShareChannel.telegram:
        return Icons.send;

      case ShareChannel.slack:
        return Icons.forum_outlined;

      case ShareChannel.copy:
        return Icons.copy_outlined;

      case ShareChannel.print:
        return Icons.print_outlined;

      case ShareChannel.exportPdf:
        return Icons.picture_as_pdf_outlined;

      case ShareChannel.exportExcel:
        return Icons.table_chart_outlined;

      case ShareChannel.system:
        return Icons.share_outlined;
    }
  }

  void _confirm() {
    Navigator.pop(
      context,

      ShareDialogResult(
        channel: _channel,

        recipient: _recipientController.text.trim().isEmpty
            ? null
            : _recipientController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),

      child: Padding(
        padding: const EdgeInsets.all(24),

        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Row(
                children: [
                  Icon(Icons.share, color: Color(0xFF2563EB)),

                  SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      "Partilhar Resposta",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,

                        fontSize: 20,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "Canal",

                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              ...ShareChannel.values.map((channel) {
                return RadioListTile<ShareChannel>(
                  dense: true,

                  value: channel,

                  groupValue: _channel,

                  secondary: Icon(_icon(channel)),

                  title: Text(channel.label),

                  onChanged: (value) {
                    setState(() {
                      _channel = value!;
                    });
                  },
                );
              }),

              if (_showRecipient) ...[
                const SizedBox(height: 10),

                TextField(
                  controller: _recipientController,

                  decoration: InputDecoration(
                    labelText: _recipientLabel,

                    border: const OutlineInputBorder(),
                  ),
                ),
              ],

              const SizedBox(height: 20),

              const Text(
                "Pré-visualização",

                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),

                  borderRadius: BorderRadius.circular(12),

                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      widget.session.title,

                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 8),

                    Text(widget.session.message),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      child: const Text("Cancelar"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _confirm,

                      icon: const Icon(Icons.send),

                      label: const Text("Partilhar"),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),

                        foregroundColor: Colors.white,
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
