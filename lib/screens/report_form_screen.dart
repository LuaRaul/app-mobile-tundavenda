import 'package:flutter/material.dart';

import '../widgets/product_row.dart';
import '../widgets/report_summary.dart';

class ReportFormScreen extends StatelessWidget {
  const ReportFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              height: 70,

              padding: const EdgeInsets.symmetric(horizontal: 16),

              decoration: const BoxDecoration(
                color: Color(0xFF0D5BFF),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),

              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Novo Relatório",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.save_outlined, color: Colors.white),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Informações Gerais",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: _fieldBox(
                            "Data",
                            "24 Mai 2024",
                            Icons.calendar_today,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _fieldBox(
                            "Vendedor",
                            "João da Silva",
                            Icons.keyboard_arrow_down,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // PESQUISA
                    Container(
                      height: 46,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),

                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Pesquisar produto...",
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.search),
                          suffixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // CABEÇALHO TABELA
                    const Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            "Produto",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        Expanded(
                          child: Center(
                            child: Text(
                              "Entrada",
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                        ),

                        Expanded(
                          child: Center(
                            child: Text(
                              "Resto",
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                        ),

                        Expanded(
                          child: Center(
                            child: Text(
                              "Venda",
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                        ),

                        Expanded(
                          flex: 2,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              "Valor",
                              style: TextStyle(fontSize: 10),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // PRODUTOS
                    const ProductRow(
                      nome: "Unitel",
                      entrada: 100,
                      resto: 20,
                      venda: 80,
                      valor: 8000,
                      iconColor: Colors.orange,
                    ),

                    const ProductRow(
                      nome: "Africell",
                      entrada: 50,
                      resto: 10,
                      venda: 40,
                      valor: 4000,
                      iconColor: Colors.purple,
                    ),

                    const ProductRow(
                      nome: "CHIPs",
                      entrada: 200,
                      resto: 50,
                      venda: 150,
                      valor: 3000,
                      iconColor: Colors.teal,
                    ),

                    const ProductRow(
                      nome: "Cartão 100",
                      entrada: 30,
                      resto: 5,
                      venda: 25,
                      valor: 2500,
                      iconColor: Colors.green,
                    ),

                    const ProductRow(
                      nome: "Cartão 200",
                      entrada: 20,
                      resto: 2,
                      venda: 18,
                      valor: 3600,
                      iconColor: Colors.green,
                    ),

                    const ProductRow(
                      nome: "Zap",
                      entrada: 40,
                      resto: 10,
                      venda: 30,
                      valor: 3000,
                      iconColor: Colors.teal,
                    ),

                    const ProductRow(
                      nome: "Aki",
                      entrada: 30,
                      resto: 5,
                      venda: 25,
                      valor: 2500,
                      iconColor: Colors.amber,
                    ),

                    const ProductRow(
                      nome: "TPA",
                      entrada: 10,
                      resto: 2,
                      venda: 8,
                      valor: 800,
                      iconColor: Colors.green,
                    ),

                    const SizedBox(height: 20),

                    const ReportSummary(totalItens: 8, totalVenda: 27400),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 52,

                      child: ElevatedButton(
                        onPressed: () {},

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF22C55E),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: const Text(
                          "Salvar Relatório",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldBox(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),

        const SizedBox(height: 6),

        Container(
          height: 48,

          padding: const EdgeInsets.symmetric(horizontal: 12),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(12),

            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),

          child: Row(
            children: [
              Expanded(
                child: Text(value, style: const TextStyle(fontSize: 13)),
              ),

              Icon(icon, size: 18, color: Colors.grey),
            ],
          ),
        ),
      ],
    );
  }
}
