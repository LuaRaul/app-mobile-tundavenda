import 'package:flutter/material.dart';

import '../../services/report_service.dart';

class ReportDetailsProducts extends StatelessWidget {
  final List<ReportProductDetail> products;

  const ReportDetailsProducts({super.key, required this.products});

  String formatMoney(double value) {
    return value
        .toStringAsFixed(0)
        .replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');
  }

  Widget buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),

      child: Text(
        text,

        textAlign: TextAlign.center,

        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Color(0xFF475569),
        ),
      ),
    );
  }

  Widget buildCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),

      child: Text(
        text,

        textAlign: TextAlign.center,

        style: const TextStyle(fontSize: 13),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              const Icon(Icons.inventory_2_outlined, color: Color(0xFF2563EB)),

              const SizedBox(width: 8),

              Text(
                'Produtos (${products.length})',

                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          if (products.isEmpty) _buildEmptyState(),

          ...products.map((product) => _buildProductCard(product)),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),

        borderRadius: BorderRadius.circular(16),
      ),

      child: const Column(
        children: [
          Icon(Icons.inventory_2_outlined, size: 48, color: Color(0xFF9CA3AF)),

          SizedBox(height: 12),

          Text('Nenhum produto encontrado'),
        ],
      ),
    );
  }

  Widget _buildInfoChip(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),

      decoration: BoxDecoration(
        color: color.withOpacity(0.08),

        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: [
          Text(
            title,

            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),

          const SizedBox(height: 4),

          Text(
            value,

            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(ReportProductDetail product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),

        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,

                decoration: BoxDecoration(
                  color: const Color(0xFFDBEAFE),

                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Icon(
                  Icons.shopping_bag_outlined,

                  color: Color(0xFF2563EB),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  product.product.nome,

                  style: const TextStyle(
                    fontWeight: FontWeight.bold,

                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildInfoChip(
                  'Entrada',
                  product.reportProduct.entrada.toString(),
                  const Color(0xFF2563EB),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _buildInfoChip(
                  'Saída',
                  product.reportProduct.saida.toString(),
                  const Color(0xFFEA580C),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: _buildInfoChip(
                  'Resto',
                  product.reportProduct.resto.toString(),
                  const Color(0xFF7C3AED),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: _buildInfoChip(
                  'Lucro',
                  '${product.reportProduct.totalLucro.toStringAsFixed(0)} Kz',
                  const Color(0xFF16A34A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
