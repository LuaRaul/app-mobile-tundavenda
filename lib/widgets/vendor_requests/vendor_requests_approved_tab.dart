import 'package:flutter/material.dart';
import 'package:meu_app/core/enums/solicitation_status.dart';

import '../../db/app_database.dart';
import '../../services/vendor_requests_service.dart';
import '../../screens/vendor_requests/vendor_request_details_screen.dart';

class VendorRequestsApprovedTab extends StatefulWidget {
  final int vendorId;

  const VendorRequestsApprovedTab({super.key, required this.vendorId});

  @override
  State<VendorRequestsApprovedTab> createState() =>
      _VendorRequestsApprovedTabState();
}

class _VendorRequestsApprovedTabState extends State<VendorRequestsApprovedTab> {
  final VendorRequestsService _service = VendorRequestsService();

  late Future<List<Solicitation>> _future;

  @override
  void initState() {
    super.initState();

    _loadData();
  }

  void _loadData() {
    _future = _service.getVendorRequestsByStatus(
      vendorId: widget.vendorId,
      status: SolicitationStatus.approved,
    );
  }

  Future<void> refresh() async {
    setState(() {
      _loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Solicitation>>(
      future: _future,

      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(30),

            child: Center(child: CircularProgressIndicator()),
          );
        }

        final requests = snapshot.data ?? [];

        if (requests.isEmpty) {
          return _emptyState();
        }

        return ListView.separated(
          shrinkWrap: true,

          physics: const NeverScrollableScrollPhysics(),

          padding: const EdgeInsets.all(12),

          itemCount: requests.length,

          separatorBuilder: (_, __) => const SizedBox(height: 12),

          itemBuilder: (context, index) {
            final request = requests[index];

            return _requestCard(request);
          },
        );
      },
    );
  }

  Widget _requestCard(Solicitation request) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),

      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => VendorRequestDetailsScreen(requestId: request.id),
          ),
        );

        refresh();
      },

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(18),

          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Solicitação #${request.id}',

                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                _statusBadge(),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(Icons.attach_money, size: 18),

                const SizedBox(width: 4),

                Text(
                  '${request.valor.toStringAsFixed(0)} Kz',

                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),

                const SizedBox(width: 4),

                Text(
                  '${request.createdAt.day}/${request.createdAt.month}/${request.createdAt.year}',
                ),
              ],
            ),

            if (request.observacao != null && request.observacao!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),

                child: Text(
                  request.observacao!,

                  maxLines: 2,

                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

      decoration: BoxDecoration(
        color: const Color(0xFF10B981).withOpacity(.12),

        borderRadius: BorderRadius.circular(20),
      ),

      child: const Text(
        'Aprovada',

        style: TextStyle(
          color: Color(0xFF10B981),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),

      child: Column(
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 70,
            color: Colors.green.shade300,
          ),

          const SizedBox(height: 16),

          const Text(
            'Nenhuma solicitação aprovada',

            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 8),

          const Text(
            'As solicitações aprovadas aparecerão aqui.',

            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
