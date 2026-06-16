import 'package:flutter/material.dart';

class ReportProductTile extends StatefulWidget {
  final Map<String, dynamic> product;
  final int initialEntrada;
  final int initialResto;
  final double initialLucro;
  final Function({
    required int entrada,
    required int resto,
    required int saida,
    required double lucro,
    required double totalVendido,
  })
  onChanged;

  const ReportProductTile({
    super.key,
    required this.product,
    required this.onChanged,
    this.initialEntrada = 0,
    this.initialResto = 0,
    this.initialLucro = 0,
  });

  @override
  State<ReportProductTile> createState() => _ReportProductTileState();
}

class _ReportProductTileState extends State<ReportProductTile> {
  final TextEditingController lucroController = TextEditingController();
  final TextEditingController entradaController = TextEditingController();

  final TextEditingController restoController = TextEditingController();

  bool expanded = true;

  int saida = 0;

  double lucro = 0;

  double totalVendido = 0;

  @override
  void initState() {
    super.initState();

    entradaController.text = widget.initialEntrada.toString();

    restoController.text = widget.initialResto.toString();

    lucroController.text = widget.initialLucro.toStringAsFixed(0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      calculate();
    });
  }

  @override
  void dispose() {
    entradaController.dispose();
    restoController.dispose();
    lucroController.dispose();
    super.dispose();
  }

  void calculate() {
    final entrada = int.tryParse(entradaController.text) ?? 0;

    final resto = int.tryParse(restoController.text) ?? 0;

    saida = entrada - resto;

    if (saida < 0) {
      saida = 0;
    }

    final precoVenda =
        double.tryParse(widget.product['precoVenda']?.toString() ?? '0') ?? 0;

    lucro = double.tryParse(lucroController.text) ?? 0;
    totalVendido = saida * precoVenda;

    widget.onChanged(
      entrada: entrada,
      resto: resto,
      saida: saida,
      lucro: lucro,
      totalVendido: totalVendido,
    );

    if (mounted) {
      setState(() {});
    }
  }

  Widget buildInputBox({
    required String title,
    required TextEditingController controller,
    required Color borderColor,
    required Color fillColor,
    required Color textColor,
    String? suffix,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title.toUpperCase(),

            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
            ),
          ),

          const SizedBox(height: 8),

          SizedBox(
            height: 72,

            child: TextField(
              controller: controller,

              keyboardType: TextInputType.number,

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),

              onChanged: (_) {
                calculate();
              },

              decoration: InputDecoration(
                filled: true,

                fillColor: fillColor,

                suffixText: suffix,

                contentPadding: const EdgeInsets.symmetric(vertical: 18),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),

                  borderSide: BorderSide(color: borderColor),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),

                  borderSide: BorderSide(color: borderColor),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildResultBox({
    required String title,
    required String value,
    required Color borderColor,
    required Color fillColor,
    required Color textColor,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title.toUpperCase(),

            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
            ),
          ),

          const SizedBox(height: 8),

          Container(
            height: 72,

            decoration: BoxDecoration(
              color: fillColor,

              borderRadius: BorderRadius.circular(16),

              border: Border.all(color: borderColor),
            ),

            alignment: Alignment.center,

            child: Text(
              value,

              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        border: Border.all(color: const Color(0xFFD6E4FF)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),

            blurRadius: 12,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      widget.product['nome']?.toString() ?? '',

                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      '${widget.product['precoVenda'] ?? 0} Kz',

                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () {
                  setState(() {
                    expanded = !expanded;
                  });
                },

                icon: Icon(
                  expanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,

                  size: 30,
                ),
              ),
            ],
          ),

          if (expanded) ...[
            const SizedBox(height: 20),

            Row(
              children: [
                buildInputBox(
                  title: 'Entrada',
                  controller: entradaController,

                  fillColor: const Color(0xFFF8FAFC),

                  borderColor: const Color(0xFFD9E2F2),

                  textColor: const Color(0xFF64748B),
                ),

                const SizedBox(width: 12),

                buildInputBox(
                  title: 'Resto',
                  controller: restoController,

                  fillColor: const Color(0xFFF8FAFC),

                  borderColor: const Color(0xFFD9E2F2),

                  textColor: const Color(0xFF64748B),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                buildResultBox(
                  title: 'Saída',

                  value: saida.toString(),

                  fillColor: const Color(0xFFF0FDF4),

                  borderColor: const Color(0xFF86EFAC),

                  textColor: const Color(0xFF16A34A),
                ),

                const SizedBox(width: 12),

                buildInputBox(
                  title: 'Lucro',
                  controller: lucroController,

                  fillColor: const Color(0xFFFFFBEB),

                  borderColor: const Color(0xFFFCD34D),

                  textColor: const Color(0xFFD97706),
                ),
              ],
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),

                borderRadius: BorderRadius.circular(16),
              ),

              child: Column(
                children: [
                  const Text(
                    'Total vendido',

                    style: TextStyle(fontSize: 14, color: Color(0xFF64748B)),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '${totalVendido.toStringAsFixed(0)} Kz',

                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
