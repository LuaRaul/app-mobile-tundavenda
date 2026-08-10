enum ShareChannel {
  whatsapp('whatsapp'),
  sms('sms'),
  email('email'),
  teams('teams'),
  telegram('telegram'),
  slack('slack'),
  copy('copy'),
  print('print'),
  exportPdf('export_pdf'),
  exportExcel('export_excel'),
  system('system');

  const ShareChannel(this.value);

  final String value;

  static ShareChannel fromValue(String value) {
    return ShareChannel.values.firstWhere(
      (channel) => channel.value == value,
      orElse: () => ShareChannel.system,
    );
  }

  bool get isWhatsapp => this == ShareChannel.whatsapp;

  bool get isSms => this == ShareChannel.sms;

  bool get isEmail => this == ShareChannel.email;

  bool get isTeams => this == ShareChannel.teams;

  bool get isTelegram => this == ShareChannel.telegram;

  bool get isSlack => this == ShareChannel.slack;

  bool get isCopy => this == ShareChannel.copy;

  bool get isPrint => this == ShareChannel.print;

  bool get isExportPdf => this == ShareChannel.exportPdf;

  bool get isExportExcel => this == ShareChannel.exportExcel;

  bool get isSystem => this == ShareChannel.system;
  String get label {
    switch (this) {
      case ShareChannel.whatsapp:
        return 'WhatsApp';

      case ShareChannel.sms:
        return 'SMS';

      case ShareChannel.email:
        return 'Email';

      case ShareChannel.teams:
        return 'Microsoft Teams';

      case ShareChannel.telegram:
        return 'Telegram';

      case ShareChannel.slack:
        return 'Slack';

      case ShareChannel.copy:
        return 'Copiar Texto';

      case ShareChannel.print:
        return 'Imprimir';

      case ShareChannel.exportPdf:
        return 'Exportar PDF';

      case ShareChannel.exportExcel:
        return 'Exportar Excel';

      case ShareChannel.system:
        return 'Sistema';
    }
  }
}
