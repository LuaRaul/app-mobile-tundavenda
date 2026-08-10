import 'package:flutter/material.dart';
import 'package:meu_app/features/requests/widgets/history/history_audit_list.dart';
import 'package:meu_app/features/requests/widgets/history/history_header.dart';
import 'package:meu_app/features/requests/widgets/history/history_load_list.dart';
import 'package:meu_app/features/requests/widgets/history/history_response_list.dart';
import 'package:meu_app/features/requests/widgets/history/history_share_list.dart';
import 'package:meu_app/features/requests/widgets/history/history_summary.dart';
import 'package:meu_app/features/requests/widgets/history/history_timeline.dart';

import '../../../../../models/admin_request_history.dart';

class HistoryBody extends StatelessWidget {
  final AdminRequestHistory history;

  const HistoryBody({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),

      children: [
        HistoryHeader(history: history),

        const SizedBox(height: 16),

        HistorySummary(history: history),

        const SizedBox(height: 24),

        HistoryTimeline(history: history),

        const SizedBox(height: 24),

        HistoryResponseList(history: history),

        const SizedBox(height: 24),

        HistoryLoadList(history: history),

        const SizedBox(height: 24),

        HistoryShareList(history: history),

        const SizedBox(height: 24),

        HistoryAuditList(history: history),

        const SizedBox(height: 40),
      ],
    );
  }
}
