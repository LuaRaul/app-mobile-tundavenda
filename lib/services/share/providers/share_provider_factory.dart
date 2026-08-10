import 'package:meu_app/core/enums/share_channel.dart';
import 'package:meu_app/core/share/providers/copy_share_provider.dart';
import 'package:meu_app/core/share/providers/email_share_provider.dart';
import 'package:meu_app/core/share/providers/pdf_share_provider.dart';
import 'package:meu_app/core/share/providers/share_provider.dart';
import 'package:meu_app/core/share/providers/sms_share_provider.dart';
import 'package:meu_app/core/share/providers/teams_share_provider.dart';
import 'package:meu_app/core/share/providers/whatsapp_share_provider.dart';

class ShareProviderFactory {
  const ShareProviderFactory._();

  static ShareProvider create(ShareChannel channel) {
    switch (channel) {
      case ShareChannel.whatsapp:
        return WhatsappShareProvider();

      case ShareChannel.email:
        return EmailShareProvider();

      case ShareChannel.sms:
        return SmsShareProvider();

      case ShareChannel.teams:
        return TeamsShareProvider();

      case ShareChannel.copy:
        return CopyShareProvider();

      case ShareChannel.exportPdf:
        return PdfShareProvider();

      default:
        throw UnsupportedError(
          'Canal de partilha não suportado: ${channel.value}',
        );
    }
  }
}
