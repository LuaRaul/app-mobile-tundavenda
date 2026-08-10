import 'package:flutter/material.dart';
import 'package:meu_app/core/enums/share_session.dart';
import 'package:meu_app/features/requests/dialogs/partial_load_dialog.dart';
import 'package:meu_app/features/requests/dialogs/reject_request_dialog.dart';
import 'package:meu_app/features/requests/dialogs/share_dialog.dart';
import 'package:meu_app/features/requests/screens/admin_request_history_screen.dart';

import 'package:meu_app/services/approval_service.dart';
import 'package:meu_app/services/partial_load_service.dart';
import 'package:meu_app/services/share_service.dart';
import 'package:meu_app/widgets/requests/dialogs/approve_request_dialog.dart';

import 'package:meu_app/core/enums/share_channel.dart';

class AdminRequestActions {
  final ApprovalService approvalService;
  final PartialLoadService partialLoadService;
  final ShareService shareService;

  const AdminRequestActions({
    required this.approvalService,
    required this.partialLoadService,
    required this.shareService,
  });

  //==================================================
  // APROVAR
  //==================================================

  Future<bool> approve({
    required BuildContext context,
    required int solicitationId,
    required int managerId,
  }) async {
    //--------------------------------------------------
    // Mensagem da aprovação
    //--------------------------------------------------

    final approveResult = await showDialog<ApproveRequestResult>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const ApproveRequestDialog(),
    );

    if (approveResult == null) {
      return false;
    }

    if (!context.mounted) {
      return false;
    }

    //--------------------------------------------------
    // Loading
    //--------------------------------------------------

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      //--------------------------------------------------
      // Aprovação
      //--------------------------------------------------

      final responseId = await approvalService.approve(
        solicitationId: solicitationId,
        managerId: managerId,
        message: approveResult.message,
      );

      if (context.mounted) {
        Navigator.pop(context);
      }

      //--------------------------------------------------
      // Preparar partilha
      //--------------------------------------------------

      final session = await shareService.prepareShare(responseId: responseId);

      if (!context.mounted) {
        return false;
      }

      //--------------------------------------------------
      // Escolha do canal
      //--------------------------------------------------

      final shareResult = await showDialog<ShareDialogResult>(
        context: context,
        barrierDismissible: false,
        builder: (_) => ShareDialog(session: session),
      );

      if (shareResult == null) {
        return true;
      }

      //--------------------------------------------------
      // Actualizar sessão
      //--------------------------------------------------

      final newSession = ShareSession(
        responseId: session.responseId,
        solicitationId: session.solicitationId,
        title: session.title,
        message: session.message,
        channel: shareResult.channel,
        recipient: shareResult.recipient,
      );

      await shareService.sendShare(newSession);

      if (!context.mounted) {
        return true;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Solicitação aprovada com sucesso.')),
      );

      return true;
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }

      return false;
    }
  }

  //==================================================
  // REJEITAR
  //==================================================

  Future<bool> reject({
    required BuildContext context,
    required int solicitationId,
    required int managerId,
  }) async {
    //--------------------------------------------------
    // Diálogo
    //--------------------------------------------------

    final result = await showDialog<RejectRequestResult>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const RejectRequestDialog(),
    );

    if (result == null) {
      return false;
    }

    if (!context.mounted) {
      return false;
    }

    //--------------------------------------------------
    // Loading
    //--------------------------------------------------

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      //--------------------------------------------------
      // Rejeitar
      //--------------------------------------------------

      await approvalService.reject(
        solicitationId: solicitationId,
        managerId: managerId,
        message: result.message,
        reason: result.reason,
      );

      if (context.mounted) {
        Navigator.pop(context);
      }

      //--------------------------------------------------
      // Mensagem
      //--------------------------------------------------

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Solicitação rejeitada com sucesso.')),
      );

      return true;
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }

      return false;
    }
  }

  //==================================================
  // CARREGAMENTO PARCIAL
  //==================================================

  Future<bool> partialLoad({
    required BuildContext context,
    required int solicitationId,
    required int managerId,
    required double requestedAmount,
    required double loadedAmount,
  }) async {
    //--------------------------------------------------
    // Abrir diálogo
    //--------------------------------------------------

    final result = await showDialog<PartialLoadResult>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PartialLoadDialog(
        requestedAmount: requestedAmount,
        loadedAmount: loadedAmount,
      ),
    );

    if (result == null || !context.mounted) {
      return false;
    }

    //--------------------------------------------------
    // Loading
    //--------------------------------------------------

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      //--------------------------------------------------
      // Registar carregamento
      //--------------------------------------------------

      final responseId = await partialLoadService.registerLoad(
        solicitationId: solicitationId,
        managerId: managerId,
        amount: result.amount,
        message: result.notes?.isNotEmpty == true
            ? result.notes!
            : 'Carregamento parcial realizado.',
        notes: result.notes,
      );

      //--------------------------------------------------
      // Preparar sessão de partilha
      //--------------------------------------------------

      final session = await shareService.prepareShare(responseId: responseId);

      //--------------------------------------------------
      // Fechar loading
      //--------------------------------------------------

      if (context.mounted) {
        Navigator.pop(context);
      }

      //--------------------------------------------------
      // Perguntar se deseja partilhar
      //--------------------------------------------------

      if (!context.mounted) {
        return true;
      }

      final share = await showDialog<ShareDialogResult>(
        context: context,
        builder: (_) => ShareDialog(session: session),
      );

      //--------------------------------------------------
      // Enviar partilha
      //--------------------------------------------------

      if (share != null) {
        await shareService.sendShare(
          session.copyWith(channel: share.channel, recipient: share.recipient),
        );
      }

      //--------------------------------------------------
      // Feedback
      //--------------------------------------------------

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Carregamento parcial registado com sucesso.'),
          ),
        );
      }

      return true;
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }

      return false;
    }
  }
  //==================================================
  // CHAT
  //==================================================

  Future<void> chat(BuildContext context, int solicitationId) async {
    // próxima implementação
  }

  //==================================================
  // PARTILHAR
  //==================================================

  Future<void> share(BuildContext context, int solicitationId) async {
    // próxima implementação
  }

  //==================================================
  // EDITAR
  //==================================================

  Future<void> edit(BuildContext context, int solicitationId) async {
    // próxima implementação
  }

  //==================================================
  // ELIMINAR
  //==================================================

  Future<void> delete(BuildContext context, int solicitationId) async {
    // próxima implementação
  }
  Future<void> history({
    required BuildContext context,
    required int solicitationId,
  }) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            AdminRequestHistoryScreen(solicitationId: solicitationId),
      ),
    );
  }
}
