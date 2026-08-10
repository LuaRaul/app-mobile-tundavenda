import 'package:flutter/material.dart';

import 'package:meu_app/core/di/service_locator.dart';
import 'package:meu_app/core/enums/share_channel.dart';
import 'package:meu_app/core/enums/share_session.dart';

import 'package:meu_app/services/share_service.dart';

class ShareSessionController extends ChangeNotifier {
  final ShareService _shareService = locator<ShareService>();

  ShareSession? _session;

  bool _loading = false;

  //==================================================
  // GETTERS
  //==================================================

  ShareSession? get session => _session;

  bool get loading => _loading;

  bool get initialized => _session != null;

  //==================================================
  // PRIVATE
  //==================================================

  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  //==================================================
  // INICIALIZAR
  //==================================================

  Future<void> initialize({required int responseId}) async {
    _setLoading(true);

    try {
      _session = await _shareService.prepareShare(responseId: responseId);
    } finally {
      _setLoading(false);
    }
  }

  //==================================================
  // CANAL
  //==================================================

  void changeChannel(ShareChannel channel) {
    if (_session == null) return;

    _session = _session!.copyWith(channel: channel);

    notifyListeners();
  }

  //==================================================
  // DESTINATÁRIO
  //==================================================

  void changeRecipient(String recipient) {
    if (_session == null) return;

    _session = _session!.copyWith(recipient: recipient);

    notifyListeners();
  }

  //==================================================
  // MENSAGEM
  //==================================================

  void changeMessage(String message) {
    if (_session == null) return;

    _session = _session!.copyWith(message: message);

    notifyListeners();
  }

  //==================================================
  // ENVIAR
  //==================================================

  Future<void> send() async {
    if (_session == null) return;

    _setLoading(true);

    try {
      await _shareService.sendShare(_session!);

      _session = _session!.copyWith(shared: true);
    } finally {
      _setLoading(false);
    }
  }

  //==================================================
  // RESET
  //==================================================

  void clear() {
    _session = null;
    notifyListeners();
  }
}
