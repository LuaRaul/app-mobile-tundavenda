import 'package:flutter/material.dart';

import '../../services/admin_requests_service.dart';

enum RequestStatusFilter { all, pending, approved, rejected }

class AdminRequestsReceivedTab extends StatefulWidget {
  const AdminRequestsReceivedTab({super.key});

  @override
  State<AdminRequestsReceivedTab> createState() =>
      _AdminRequestsReceivedTabState();
}

class _AdminRequestsReceivedTabState extends State<AdminRequestsReceivedTab> {
  final AdminRequestsService _service = AdminRequestsService();

  RequestStatusFilter filter = RequestStatusFilter.pending;

  Future<List<AdminRequestListItem>> _loadData() {
    switch (filter) {
      case RequestStatusFilter.pending:
        return _service.getRequests(status: 1);

      case RequestStatusFilter.approved:
        return _service.getRequests(status: 2);

      case RequestStatusFilter.rejected:
        return _service.getRequests(status: 3);

      case RequestStatusFilter.all:
        return _service.getRequests();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),

        _buildFilters(),

        const SizedBox(height: 16),

        FutureBuilder<List<AdminRequestListItem>>(
          future: _loadData(),

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(30),

                child: Center(child: CircularProgressIndicator()),
              );
            }

            final requests = snapshot.data ?? [];

            if (requests.isEmpty) {
              return _buildEmptyState();
            }

            return ListView.separated(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              padding: const EdgeInsets.symmetric(horizontal: 12),

              itemCount: requests.length,

              separatorBuilder: (_, __) => const SizedBox(height: 12),

              itemBuilder: (context, index) {
                final item = requests[index];

                return _buildCard(item);
              },
            );
          },
        ),

        const SizedBox(height: 30),
      ],
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,

      padding: const EdgeInsets.symmetric(horizontal: 12),

      child: Row(
        children: [
          _chip('Pendentes', RequestStatusFilter.pending),

          const SizedBox(width: 8),

          _chip('Aprovadas', RequestStatusFilter.approved),

          const SizedBox(width: 8),

          _chip('Rejeitadas', RequestStatusFilter.rejected),

          const SizedBox(width: 8),

          _chip('Todas', RequestStatusFilter.all),
        ],
      ),
    );
  }

  Widget _chip(String label, RequestStatusFilter value) {
    final active = filter == value;

    return InkWell(
      borderRadius: BorderRadius.circular(30),

      onTap: () {
        setState(() {
          filter = value;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

        decoration: BoxDecoration(
          color: active ? const Color(0xFF2563EB) : Colors.white,

          borderRadius: BorderRadius.circular(30),

          border: Border.all(
            color: active ? const Color(0xFF2563EB) : const Color(0xFFE5E7EB),
          ),
        ),

        child: Text(
          label,

          style: TextStyle(
            color: active ? Colors.white : Colors.black87,

            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildCard(AdminRequestListItem item) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),

      onTap: () {
        // TODO
        // AdminRequestDetailsScreen
      },

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(16),

          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.vendedorNome,

                    style: const TextStyle(
                      fontSize: 16,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                _statusBadge(item.status),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              item.tipo,

              style: const TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 4),

            Text(item.subtipo, style: TextStyle(color: Colors.grey.shade600)),

            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(Icons.attach_money, size: 18),

                const SizedBox(width: 4),

                Text('${item.valor.toStringAsFixed(0)} Kz'),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),

                const SizedBox(width: 4),

                Text(
                  '${item.createdAt.day}/${item.createdAt.month}/${item.createdAt.year}',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(int status) {
    String text;
    Color color;

    switch (status) {
      case 2:
        text = 'Aprovada';
        color = const Color(0xFF10B981);
        break;

      case 3:
        text = 'Rejeitada';
        color = const Color(0xFFEF4444);
        break;

      default:
        text = 'Pendente';
        color = const Color(0xFFF59E0B);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

      decoration: BoxDecoration(
        color: color.withOpacity(.12),

        borderRadius: BorderRadius.circular(20),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: color,

          fontWeight: FontWeight.bold,

          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),

      child: Column(
        children: [
          Icon(Icons.inbox_outlined, size: 70, color: Colors.grey.shade400),

          const SizedBox(height: 16),

          const Text(
            'Nenhuma solicitação encontrada',

            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
