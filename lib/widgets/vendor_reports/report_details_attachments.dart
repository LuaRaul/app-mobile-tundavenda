import 'dart:io';

import 'package:flutter/material.dart';

import '../../db/app_database.dart';

class ReportDetailsAttachments extends StatelessWidget {
  final List<ReportAttachment> attachments;

  const ReportDetailsAttachments({super.key, required this.attachments});

  void openImage(BuildContext context, String path) {
    showDialog(
      context: context,

      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,

          child: InteractiveViewer(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: Image.file(File(path), fit: BoxFit.contain),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (attachments.isEmpty) {
      return Container(
        width: double.infinity,

        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(24),

          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),

        child: const Center(child: Text('Nenhum comprovativo anexado')),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              '📷 Comprovativos de Venda (${attachments.length})',

              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            Text(
              '${attachments.length} comprovativo(s) anexado(s)',

              style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13),
            ),
          ],
        ),

        const SizedBox(height: 16),

        Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,

            children: attachments.map((attachment) {
              final imageFile = File(attachment.caminhoFicheiro);

              return GestureDetector(
                onTap: () {
                  openImage(context, attachment.caminhoFicheiro);
                },

                child: Container(
                  width: 130,
                  height: 130,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),

                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),

                    child: imageFile.existsSync()
                        ? Image.file(imageFile, fit: BoxFit.cover)
                        : const Center(child: Icon(Icons.broken_image)),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
