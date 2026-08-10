import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../models/admin_request_history.dart';
import '../../../services/admin_request_history_service.dart';

import '../widgets/history/history_body.dart';

class AdminRequestHistoryScreen extends StatefulWidget {
  final int solicitationId;

  const AdminRequestHistoryScreen({super.key, required this.solicitationId});

  @override
  State<AdminRequestHistoryScreen> createState() =>
      _AdminRequestHistoryScreenState();
}

class _AdminRequestHistoryScreenState extends State<AdminRequestHistoryScreen> {
  late final AdminRequestHistoryService _service;

  late Future<AdminRequestHistory> _future;

  @override
  void initState() {
    super.initState();

    _service = GetIt.I<AdminRequestHistoryService>();

    _load();
  }

  void _load() {
    _future = _service.load(widget.solicitationId);
  }

  Future<void> _refresh() async {
    setState(() {
      _load();
    });

    await _future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico da Solicitação')),

      body: FutureBuilder<AdminRequestHistory>(
        future: _future,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),

                child: Text(snapshot.error.toString()),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('Nenhum histórico encontrado.'));
          }

          return RefreshIndicator(
            onRefresh: _refresh,

            child: HistoryBody(history: snapshot.data!),
          );
        },
      ),
    );
  }
}
