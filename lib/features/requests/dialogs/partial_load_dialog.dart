import 'package:flutter/material.dart';

class PartialLoadResult {
  final double amount;
  final String? notes;

  const PartialLoadResult({required this.amount, this.notes});
}

class PartialLoadDialog extends StatefulWidget {
  final double requestedAmount;
  final double loadedAmount;

  const PartialLoadDialog({
    super.key,
    required this.requestedAmount,
    required this.loadedAmount,
  });

  @override
  State<PartialLoadDialog> createState() => _PartialLoadDialogState();
}

class _PartialLoadDialogState extends State<PartialLoadDialog> {
  final _formKey = GlobalKey<FormState>();

  final _amountController = TextEditingController();

  final _notesController = TextEditingController();

  double get _remaining => widget.requestedAmount - widget.loadedAmount;

  @override
  void dispose() {
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _confirm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.pop(
      context,
      PartialLoadResult(
        amount: double.parse(_amountController.text.replaceAll(',', '.')),
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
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
                    Icon(
                      Icons.account_balance_wallet,
                      color: Color(0xFFF59E0B),
                    ),

                    SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        'Carregamento Parcial',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Text(
                  'Solicitado: ${widget.requestedAmount.toStringAsFixed(2)} Kz',
                ),

                const SizedBox(height: 8),

                Text(
                  'Já carregado: ${widget.loadedAmount.toStringAsFixed(2)} Kz',
                ),

                const SizedBox(height: 8),

                Text(
                  'Restante: ${_remaining.toStringAsFixed(2)} Kz',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: _amountController,

                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),

                  decoration: const InputDecoration(
                    labelText: 'Valor a carregar',
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Informe o valor.';
                    }

                    final amount = double.tryParse(value.replaceAll(',', '.'));

                    if (amount == null) {
                      return 'Valor inválido.';
                    }

                    if (amount <= 0) {
                      return 'Valor inválido.';
                    }

                    if (amount > _remaining) {
                      return 'O valor ultrapassa o restante.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: _notesController,

                  maxLines: 3,

                  decoration: const InputDecoration(
                    labelText: 'Observações',
                    border: OutlineInputBorder(),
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

                        child: const Text('Cancelar'),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _confirm,

                        icon: const Icon(Icons.check),

                        label: const Text('Confirmar'),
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
