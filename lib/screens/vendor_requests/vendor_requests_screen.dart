import 'package:flutter/material.dart';
import 'package:meu_app/core/enums/solicitation_status.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_requests_header.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_requests_stats.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_requests_tabs.dart';

import '../../db/app_database.dart';
import '../../services/session_service.dart';
import '../../services/vendor_requests_service.dart';

import 'vendor_new_request_screen.dart';
import 'vendor_request_details_screen.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_requests_pending_tab.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_requests_approved_tab.dart';
import 'package:meu_app/widgets/vendor_requests/vendor_requests_rejected_tab.dart';

class VendorRequestsScreen extends StatefulWidget {
  const VendorRequestsScreen({super.key});

  @override
  State<VendorRequestsScreen> createState() => _VendorRequestsScreenState();
}

class _VendorRequestsScreenState extends State<VendorRequestsScreen> {
  final VendorRequestsService _service = VendorRequestsService();

  int? vendorId;

  bool loading = true;

  int pending = 0;
  int approved = 0;
  int rejected = 0;

  VendorRequestsTab selectedTab = VendorRequestsTab.pending;
  @override
  void initState() {
    super.initState();
    selectedTab = VendorRequestsTab.pending;
    loadData();
  }

  Widget _buildContent() {
    switch (selectedTab) {
      case VendorRequestsTab.pending:
        return VendorRequestsPendingTab(vendorId: vendorId!);

      case VendorRequestsTab.approved:
        return VendorRequestsApprovedTab(vendorId: vendorId!);

      case VendorRequestsTab.rejected:
        return VendorRequestsRejectedTab(vendorId: vendorId!);
    }
  }

  int get currentStatus {
    switch (selectedTab) {
      case VendorRequestsTab.pending:
        return 1;

      case VendorRequestsTab.approved:
        return 2;

      case VendorRequestsTab.rejected:
        return 3;
    }
  }

  Future<void> loadData() async {
    final id = await SessionService.getUserId();

    if (id == null) {
      return;
    }

    final pendingCount = await _service.getPendingCount(id);

    final approvedCount = await _service.getApprovedCount(id);

    final rejectedCount = await _service.getRejectedCount(id);

    if (!mounted) return;

    setState(() {
      vendorId = id;

      pending = pendingCount;
      approved = approvedCount;
      rejected = rejectedCount;

      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF2563EB),

        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const VendorNewRequestScreen()),
          );

          loadData();
        },

        icon: const Icon(Icons.add),

        label: const Text('Nova Solicitação'),
      ),

      body: RefreshIndicator(
        onRefresh: loadData,

        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),

          slivers: [
            SliverToBoxAdapter(
              child: VendorRequestsHeader(
                totalRequests: pending + approved + rejected,
              ),
            ),

            SliverToBoxAdapter(
              child: VendorRequestsStats(
                pending: pending,
                approved: approved,
                rejected: rejected,
              ),
            ),

            SliverToBoxAdapter(
              child: VendorRequestsTabs(
                selectedTab: selectedTab,

                onChanged: (tab) {
                  setState(() {
                    selectedTab = tab;
                  });
                },
              ),
            ),

            SliverToBoxAdapter(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(20, 55, 20, 25),

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D5BFF), Color(0xFF3B82F6)],
        ),

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),

      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            'Solicitações',

            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 6),

          Text(
            'Gerencie seus pedidos ao gestor',

            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Row(
        children: [
          Expanded(
            child: _statCard('Pendentes', pending, const Color(0xFFF59E0B)),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _statCard('Aprovadas', approved, const Color(0xFF10B981)),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: _statCard('Rejeitadas', rejected, const Color(0xFFEF4444)),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String title, int value, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        children: [
          Text(
            value.toString(),

            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),

          const SizedBox(height: 4),

          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _requestCard(Solicitation request) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),

      child: InkWell(
        borderRadius: BorderRadius.circular(18),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VendorRequestDetailsScreen(requestId: request.id),
            ),
          );
        },

        child: Container(
          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(18),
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
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),

                  _statusBadge(request.status),
                ],
              ),

              const SizedBox(height: 10),

              Text(
                '${request.valor.toStringAsFixed(0)} Kz',

                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                request.observacao ?? '',

                maxLines: 2,

                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusBadge(String status) {
    Color color;
    String text;

    if (status == SolicitationStatus.approved.value) {
      color = const Color(0xFF10B981);
      text = 'Aprovada';
    } else if (status == SolicitationStatus.rejected.value) {
      color = const Color(0xFFEF4444);
      text = 'Rejeitada';
    } else {
      color = const Color(0xFFF59E0B);
      text = 'Pendente';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(Icons.inbox_outlined, size: 80, color: Colors.grey.shade400),

          const SizedBox(height: 16),

          const Text(
            'Nenhuma solicitação encontrada',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
