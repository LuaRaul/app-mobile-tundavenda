import 'package:flutter/material.dart';
import 'package:meu_app/core/enums/solicitation_status.dart';

import '../../db/app_database.dart';
import '../../services/vendor_requests_service.dart';

class VendorRequestDetailsScreen extends StatefulWidget {
  final int requestId;

  const VendorRequestDetailsScreen({super.key, required this.requestId});

  @override
  State<VendorRequestDetailsScreen> createState() =>
      _VendorRequestDetailsScreenState();
}

class _VendorRequestDetailsScreenState
    extends State<VendorRequestDetailsScreen> {
  final VendorRequestsService _service = VendorRequestsService();

  Solicitation? request;

  bool loading = true;

  @override
  void initState() {
    super.initState();

    loadDetails();
  }

  Future<void> loadDetails() async {
    final result = await _service.getRequestDetails(widget.requestId);

    if (!mounted) return;

    setState(() {
      request = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (request == null) {
      return const Scaffold(
        body: Center(child: Text('Solicitação não encontrada')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: RefreshIndicator(
        onRefresh: loadDetails,

        child: ListView(
          padding: EdgeInsets.zero,

          children: [
            _buildHeader(),

            const SizedBox(height: 16),

            _buildMainInfo(),

            const SizedBox(height: 16),

            _buildStatusCard(),

            const SizedBox(height: 16),

            _buildObservationCard(),

            const SizedBox(height: 16),

            _buildDatesCard(),

            const SizedBox(height: 24),

            if (request!.status == 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),

                child: SizedBox(
                  height: 55,

                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4444),

                      foregroundColor: Colors.white,
                    ),

                    onPressed: _cancelRequest,

                    icon: const Icon(Icons.cancel_outlined),

                    label: const Text('Cancelar Solicitação'),
                  ),
                ),
              ),

            const SizedBox(height: 30),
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

      child: Row(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(12),

            onTap: () {
              Navigator.pop(context);
            },

            child: Container(
              width: 42,
              height: 42,

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.15),

                borderRadius: BorderRadius.circular(12),
              ),

              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  'Detalhes',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'Solicitação #${request!.id}',

                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),

          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),

              borderRadius: BorderRadius.circular(12),
            ),

            child: const Icon(Icons.assignment_outlined, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildMainInfo() {
    return _card(
      child: Column(
        children: [
          _infoRow('ID', '#${request!.id}'),

          _divider(),

          _infoRow('Valor', '${request!.valor.toStringAsFixed(0)} Kz'),

          _divider(),

          _infoRow('Estado', _statusText(request!.status)),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    Color color;

    switch (request!.status) {
      case 2:
        color = const Color(0xFF10B981);
        break;

      case 3:
        color = const Color(0xFFEF4444);
        break;

      default:
        color = const Color(0xFFF59E0B);
    }

    return _card(
      child: Column(
        children: [
          Icon(Icons.verified_outlined, color: color, size: 42),

          const SizedBox(height: 10),

          Text(
            _statusText(request!.status),

            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildObservationCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            'Observação',

            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Text(
            request!.observacao?.isNotEmpty == true
                ? request!.observacao!
                : 'Sem observações',
          ),
        ],
      ),
    );
  }

  Widget _buildDatesCard() {
    return _card(
      child: Column(
        children: [
          _infoRow('Criada em', _formatDate(request!.createdAt)),

          _divider(),

          _infoRow('Atualizada em', _formatDate(request!.updatedAt)),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),
      ),

      child: child,
    );
  }

  Widget _divider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 10),

      child: Divider(height: 1),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        Expanded(
          child: Text(label, style: TextStyle(color: Colors.grey.shade600)),
        ),

        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  String _statusText(String status) {
    if (status == SolicitationStatus.approved.value) {
      return 'Aprovada';
    } else if (status == SolicitationStatus.rejected.value) {
      return 'Rejeitada';
    } else {
      return 'Pendente';
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) {
      return '-';
    }

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year} '
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _cancelRequest() async {
    final confirm = await showDialog<bool>(
      context: context,

      builder: (_) {
        return AlertDialog(
          title: const Text('Cancelar Solicitação'),

          content: const Text('Deseja realmente cancelar esta solicitação?'),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },

              child: const Text('Não'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },

              child: const Text('Sim'),
            ),
          ],
        );
      },
    );

    if (confirm != true) {
      return;
    }

    await _service.cancelRequest(request!.id);

    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Solicitação cancelada com sucesso')),
      );

    await loadDetails();
  }
}
