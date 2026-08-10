import 'package:flutter/material.dart';
import 'package:meu_app/core/di/service_locator.dart';
import 'package:meu_app/screens/main/main_screen.dart';

import '../../db/app_database.dart';

import '../../services/admin_requests_service.dart';

import '../../widgets/admin_requests/admin_request_details_header.dart';
import '../../widgets/navigation/app_bottom_navigation.dart';

import '../main/main_screen.dart';
import '../../features/requests/screens/admin_request_history_screen.dart';

class AdminRequestDetailsScreen extends StatefulWidget {
  final int requestId;

  const AdminRequestDetailsScreen({super.key, required this.requestId});

  @override
  State<AdminRequestDetailsScreen> createState() =>
      _AdminRequestDetailsScreenState();
}

class _AdminRequestDetailsScreenState extends State<AdminRequestDetailsScreen> {
  final AdminRequestsService _service = locator<AdminRequestsService>();
  final TextEditingController adminNoteController = TextEditingController();

  bool loading = true;

  Solicitation? request;
  User? vendedor;
  @override
  void initState() {
    super.initState();

    loadData();
  }

  Future<void> loadData() async {
    setState(() {
      loading = true;
    });

    request = await _service.getRequestById(widget.requestId);
    vendedor = await _service.getVendor(request!.vendedorId);
    adminNoteController.text = request?.notaAdmin ?? '';

    if (mounted) {
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> approve() async {
    if (request == null) return;

    await _service.approveRequest(
      requestId: request!.id,

      adminId: 1,

      notaAdmin: adminNoteController.text,
    );

    await loadData();

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Solicitação aprovada')));
  }

  Future<void> reject() async {
    if (request == null) return;

    await _service.rejectRequest(
      requestId: request!.id,

      adminId: 1,

      notaAdmin: adminNoteController.text,
    );

    await loadData();

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Solicitação rejeitada')));
  }

  Future<void> delete() async {
    if (request == null) return;

    await _service.deleteRequest(request!.id);

    if (!mounted) return;

    Navigator.pop(context, true);
  }

  Future<void> _openHistory() async {
    if (request == null) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AdminRequestHistoryScreen(solicitationId: request!.id),
      ),
    );

    if (!mounted) return;

    await loadData();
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

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: loadData,

          child: ListView(
            padding: const EdgeInsets.all(20),

            children: [
              AdminRequestDetailsHeader(
                requestId: request!.id,

                status: request!.status,

                vendedorNome: vendedor?.nome ?? 'Vendedor',
              ),
              const SizedBox(height: 20),

              _statusCard(),

              const SizedBox(height: 16),

              _infoCard(),

              const SizedBox(height: 20),

              _adminNoteCard(),

              const SizedBox(height: 24),

              _actionButtons(),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 2,

        onTap: (index) {
          Navigator.pushAndRemoveUntil(
            context,

            MaterialPageRoute(builder: (_) => MainScreen(initialIndex: index)),

            (route) => false,
          );
        },
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(Icons.arrow_back_ios),
        ),

        const Expanded(
          child: Text(
            'Detalhes da Solicitação',

            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _statusCard() {
    Color color;

    String text;

    switch (request!.status) {
      case 2:
        color = Colors.green;
        text = 'APROVADA';
        break;

      case 3:
        color = Colors.red;
        text = 'REJEITADA';
        break;

      default:
        color = Colors.orange;
        text = 'PENDENTE';
    }

    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: color.withOpacity(.1),

        borderRadius: BorderRadius.circular(16),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: color,

          fontWeight: FontWeight.bold,

          fontSize: 16,
        ),
      ),
    );
  }

  Widget _infoCard() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        children: [
          _info('ID', request!.id.toString()),

          _info('Valor', '${request!.valor.toStringAsFixed(0)} Kz'),

          _info('Observação', request!.observacao ?? '-'),
        ],
      ),
    );
  }

  Widget _adminNoteCard() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),
      ),

      child: TextField(
        controller: adminNoteController,

        maxLines: 4,

        decoration: const InputDecoration(labelText: 'Comentário Admin'),
      ),
    );
  }

  Widget _actionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,

          child: ElevatedButton.icon(
            onPressed: request!.status == 2 ? null : approve,

            icon: const Icon(Icons.check),

            label: const Text('Aprovar'),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,

          child: ElevatedButton.icon(
            onPressed: request!.status == 3 ? null : reject,

            icon: const Icon(Icons.close),

            label: const Text('Rejeitar'),
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _openHistory,
            icon: const Icon(Icons.history),
            label: const Text('Histórico'),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,

          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),

            onPressed: delete,

            icon: const Icon(Icons.delete),

            label: const Text('Eliminar'),
          ),
        ),
      ],
    );
  }

  Widget _info(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        children: [
          Expanded(child: Text(title)),

          Expanded(
            child: Text(
              value,

              textAlign: TextAlign.right,

              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    adminNoteController.dispose();
    super.dispose();
  }
}
