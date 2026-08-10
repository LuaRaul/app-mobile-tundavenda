import 'package:meu_app/core/enums/share_channel.dart';

class ShareSession {
  final int responseId;

  final int solicitationId;

  final ShareChannel channel;

  final String title;

  final String message;

  final String? recipient;

  final bool shared;

  const ShareSession({
    required this.responseId,
    required this.solicitationId,
    required this.channel,
    required this.title,
    required this.message,
    this.recipient,
    this.shared = false,
  });

  ShareSession copyWith({
    int? responseId,
    int? solicitationId,
    ShareChannel? channel,
    String? title,
    String? message,
    String? recipient,
    bool? shared,
  }) {
    return ShareSession(
      responseId: responseId ?? this.responseId,
      solicitationId: solicitationId ?? this.solicitationId,
      channel: channel ?? this.channel,
      title: title ?? this.title,
      message: message ?? this.message,
      recipient: recipient ?? this.recipient,
      shared: shared ?? this.shared,
    );
  }
}
