import 'package:flutter/material.dart';

class ReportCashSection extends StatefulWidget {
  final double initialDinheiroMao;
  final double initialFechoTpa;
  final Function({
    required double dinheiroMao,
    required double fechoTpa,
    required double totalCaixa,
  })
  onChanged;

  const ReportCashSection({
    super.key,
    required this.onChanged,
    this.initialDinheiroMao = 0,
    this.initialFechoTpa = 0,
  });
  @override
  State<ReportCashSection> createState() => _ReportCashSectionState();
}

class _ReportCashSectionState extends State<ReportCashSection> {
  final TextEditingController dinheiroController = TextEditingController();

  final TextEditingController tpaController = TextEditingController();

  double totalCaixa = 0;

  @override
  void initState() {
    super.initState();

    dinheiroController.text = widget.initialDinheiroMao.toStringAsFixed(0);

    tpaController.text = widget.initialFechoTpa.toStringAsFixed(0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      calculate();
    });
  }

  void calculate() {
    final dinheiro = double.tryParse(dinheiroController.text) ?? 0;

    final tpa = double.tryParse(tpaController.text) ?? 0;

    totalCaixa = dinheiro + tpa;

    widget.onChanged(
      dinheiroMao: dinheiro,
      fechoTpa: tpa,
      totalCaixa: totalCaixa,
    );

    setState(() {});
  }

  Widget buildInput({
    required String label,
    required IconData icon,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          label,

          style: const TextStyle(
            fontSize: 14,

            fontWeight: FontWeight.w600,

            color: Color(0xFF374151),
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,

          keyboardType: TextInputType.number,

          onChanged: (_) {
            calculate();
          },

          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: const Color(0xFF2563EB)),

            filled: true,

            fillColor: const Color(0xFFF9FAFB),

            hintText: '0',

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),

              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),

              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFE5E7EB)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),

            blurRadius: 10,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,

                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(.12),

                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Icon(
                  Icons.account_balance_wallet,

                  color: Color(0xFF10B981),
                ),
              ),

              const SizedBox(width: 12),

              const Text(
                'Caixa',

                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 20),

          buildInput(
            label: 'Dinheiro em Mão',

            icon: Icons.payments_outlined,

            controller: dinheiroController,
          ),

          const SizedBox(height: 16),

          buildInput(
            label: 'Fecho TPA',

            icon: Icons.credit_card,

            controller: tpaController,
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),

              borderRadius: BorderRadius.circular(14),
            ),

            child: Column(
              children: [
                const Text(
                  'Total Caixa',

                  style: TextStyle(color: Color(0xFF059669)),
                ),

                const SizedBox(height: 6),

                Text(
                  '${totalCaixa.toStringAsFixed(0)} Kz',

                  style: const TextStyle(
                    fontSize: 24,

                    fontWeight: FontWeight.bold,

                    color: Color(0xFF059669),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
