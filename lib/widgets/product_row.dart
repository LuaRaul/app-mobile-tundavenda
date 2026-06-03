import 'package:flutter/material.dart';

class ProductRow extends StatelessWidget {
  final String nome;
  final int entrada;
  final int resto;
  final int venda;
  final double valor;
  final Color iconColor;

  const ProductRow({
    super.key,
    required this.nome,
    required this.entrada,
    required this.resto,
    required this.venda,
    required this.valor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        children: [
          // Produto
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,

                  decoration: BoxDecoration(
                    color: iconColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    nome,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Entrada
          Expanded(child: _cell(entrada.toString())),

          // Resto
          Expanded(child: _cell(resto.toString())),

          // Venda
          Expanded(child: _cell(venda.toString())),

          // Valor
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerRight,

              child: Text(
                valor.toStringAsFixed(2),

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cell(String value) {
    return Center(
      child: Container(
        width: 42,
        height: 32,

        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE5E7EB)),

          borderRadius: BorderRadius.circular(8),
        ),

        child: Center(child: Text(value, style: const TextStyle(fontSize: 12))),
      ),
    );
  }
}
