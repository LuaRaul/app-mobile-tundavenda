import 'package:flutter/material.dart';

class VendorNewRequestSubmitButton extends StatelessWidget {
  final bool saving;
  final VoidCallback onSubmit;

  const VendorNewRequestSubmitButton({
    super.key,
    required this.saving,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,

      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),

        decoration: BoxDecoration(
          color: Colors.white,

          border: Border(top: BorderSide(color: Colors.grey.shade200)),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.04),

              blurRadius: 12,

              offset: const Offset(0, -2),
            ),
          ],
        ),

        child: SizedBox(
          height: 56,

          child: ElevatedButton.icon(
            onPressed: saving ? null : onSubmit,

            icon: saving
                ? const SizedBox(
                    width: 20,
                    height: 20,

                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.send_rounded, size: 20),

            label: Text(
              saving ? 'A enviar solicitação...' : 'Enviar Solicitação',

              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),

            style: ElevatedButton.styleFrom(
              elevation: 0,

              backgroundColor: const Color(0xFF2563EB),

              foregroundColor: Colors.white,

              disabledBackgroundColor: const Color(0xFF93C5FD),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
