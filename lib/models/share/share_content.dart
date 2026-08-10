import 'package:meu_app/core/enums/share_channel.dart';

class ShareContent {
  final String title;

  final String message;

  final ShareChannel channel;

  final String? recipient;

  const ShareContent({
    required this.title,
    required this.message,
    required this.channel,
    this.recipient,
  });

  ShareContent copyWith({
    String? title,
    String? message,
    ShareChannel? channel,
    String? recipient,
  }) {
    return ShareContent(
      title: title ?? this.title,
      message: message ?? this.message,
      channel: channel ?? this.channel,
      recipient: recipient ?? this.recipient,
    );
  }

  @override
  String toString() {
    return '$title\n\n$message';
  }
}
