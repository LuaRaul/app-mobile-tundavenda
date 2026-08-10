import 'package:drift/drift.dart';

import 'package:meu_app/core/constants/audit_actions.dart';
import 'package:meu_app/core/enums/share_channel.dart';
import 'package:meu_app/core/enums/share_session.dart';
import 'package:meu_app/db/app_database.dart';

import 'package:meu_app/models/share/share_content.dart';

import 'package:meu_app/repositories/solicitation_response_repository.dart';
import 'package:meu_app/repositories/solicitation_share_repository.dart';

import 'audit_service.dart';

import 'share/providers/share_provider_factory.dart';

class ShareService {
  final SolicitationShareRepository _shareRepository;

  final SolicitationResponseRepository _responseRepository;

  final AuditService _auditService;

  ShareService(
    this._shareRepository,
    this._responseRepository,
    this._auditService,
  );

  //==================================================
  // PREPARAR PARTILHA
  //==================================================

  Future<ShareSession> prepareShare({
    required int responseId,
    ShareChannel channel = ShareChannel.whatsapp,
    String? recipient,
  }) async {
    final response = await _responseRepository.getById(responseId);

    if (response == null) {
      throw Exception('Resposta não encontrada.');
    }

    return ShareSession(
      responseId: response.id,
      solicitationId: response.solicitationId,
      channel: channel,
      recipient: recipient,
      title: 'Resposta da Solicitação',
      message: response.message,
    );
  }

  //==================================================
  // ENVIAR PARTILHA
  //==================================================

  Future<void> sendShare(ShareSession session) async {
    final provider = ShareProviderFactory.create(session.channel);

    final content = ShareContent(
      title: session.title,
      message: session.message,
      recipient: session.recipient,
      channel: session.channel,
    );

    await provider.share(content);

    final response = await _responseRepository.getById(session.responseId);

    if (response == null) {
      throw Exception('Resposta não encontrada.');
    }

    await _shareRepository.create(
      SolicitationSharesCompanion.insert(
        solicitationId: response.solicitationId,
        sharedBy: response.responderId,
        channel: session.channel.value,
        recipient: Value(session.recipient),
      ),
    );

    await _responseRepository.markAsShared(
      responseId: session.responseId,
      channel: session.channel.value,
    );

    await _auditService.log(
      solicitationId: response.solicitationId,
      userId: response.responderId,
      action: AuditActions.share,
      newData: {'responseId': response.id, 'channel': session.channel.value},
    );
  }

  //==================================================
  // HISTÓRICO
  //==================================================

  Future<List<SolicitationShare>> history(int solicitationId) {
    return _shareRepository.getBySolicitation(solicitationId);
  }
}
