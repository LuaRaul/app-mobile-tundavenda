import 'package:intl/intl.dart';

import '../../db/app_database.dart';

class ShareMessageBuilder {
  const ShareMessageBuilder._();

  static String solicitation({
    required Solicitation solicitation,
    required String vendedor,
    required String tipo,
    required String subtipo,
  }) {
    final data = DateFormat('dd/MM/yyyy HH:mm').format(solicitation.createdAt);

    return '''
Solicitação Nº ${solicitation.id}

Vendedor:
$vendedor

Tipo:
$tipo

Subtipo:
$subtipo

Valor:
${solicitation.valor.toStringAsFixed(2)} Kz

Estado:
${solicitation.status}

Data:
$data
''';
  }

  static String approval({
    required Solicitation solicitation,
    required String vendedor,
    String? resposta,
  }) {
    return '''
Solicitação Nº ${solicitation.id}

Vendedor:
$vendedor

Estado:
Aprovada

${resposta ?? ''}
''';
  }

  static String rejection({
    required Solicitation solicitation,
    required String vendedor,
    required String motivo,
  }) {
    return '''
Solicitação Nº ${solicitation.id}

Vendedor:
$vendedor

Estado:
Rejeitada

Motivo

$motivo
''';
  }

  static String partialLoad({
    required Solicitation solicitation,
    required double amount,
    required double total,
  }) {
    return '''
Solicitação Nº ${solicitation.id}

Carregamento Parcial

Valor carregado

${amount.toStringAsFixed(2)} Kz

Total carregado

${total.toStringAsFixed(2)} Kz
''';
  }
}
