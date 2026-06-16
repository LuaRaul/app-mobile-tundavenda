import 'package:flutter/material.dart';
import '../../screens/admin_request/admin_requests_screen.dart';

class DashboardActions extends StatelessWidget {
  final Function(int) onNavigate;

  const DashboardActions({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Row(
            children: [
              Icon(Icons.flash_on, color: Color(0xFF2563EB), size: 20),

              SizedBox(width: 8),

              Text(
                "Ações Rápidas",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 16),

          _actionCard(
            icon: Icons.point_of_sale,
            title: "Registar Vendas",
            subtitle: "Criar um novo relatório de vendas",
            color: const Color(0xFF2563EB),
            onTap: () {},
          ),

          _actionCard(
            icon: Icons.inventory_outlined,
            title: "Gerir Entradas",
            subtitle: "Controlar entradas de stock",
            color: const Color(0xFF10B981),
            onTap: () {},
          ),

          _actionCard(
            icon: Icons.shopping_bag_outlined,
            title: "Gerir Produtos",
            subtitle: "Consultar e atualizar produtos",
            color: const Color(0xFFF59E0B),

            onTap: () {
              onNavigate(1);
            },
          ),

          _actionCard(
            icon: Icons.people_outline,
            title: "Gerir Vendedores",
            subtitle: "Administrar vendedores",
            color: const Color(0xFF8B5CF6),

            onTap: () {
              onNavigate(2);
            },
          ),

          _actionCard(
            icon: Icons.description_outlined,
            title: "Ver Relatórios",
            subtitle: "Consultar relatórios enviados",
            color: const Color(0xFFEF4444),

            onTap: () {
              onNavigate(3);
            },
          ),

          _actionCard(
            icon: Icons.assignment_outlined,
            title: "Solicitações",
            subtitle: "Visualizar pedidos pendentes",
            color: const Color(0xFF06B6D4),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdminRequestsScreen()),
              );
            },
          ),
          _actionCard(
            icon: Icons.settings_outlined,
            title: "Configurações",
            subtitle: "Definições gerais da aplicação",
            color: const Color(0xFF64748B),

            onTap: () {
              onNavigate(4);
            },
          ),
        ],
      ),
    );
  }

  Widget _actionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(16),

      child: Container(
        margin: const EdgeInsets.only(bottom: 12),

        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(16),

          border: Border.all(color: const Color(0xFFE5E7EB)),

          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(.02), blurRadius: 8),
          ],
        ),

        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,

              decoration: BoxDecoration(
                color: color.withOpacity(.12),

                borderRadius: BorderRadius.circular(14),
              ),

              child: Icon(icon, color: color, size: 28),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,

                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),

            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
