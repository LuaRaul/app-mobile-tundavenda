import 'user.dart';
import 'cash_report.dart';
import 'report_item.dart';

class Report {
  final int? id;

  final User vendedor;

  final DateTime data;

  final List<ReportItem> itens;

  final CashReport caixa;

  Report({
    this.id,
    required this.vendedor,
    required this.data,
    required this.itens,
    required this.caixa,
  });

  double get totalVendas {
    double total = 0;

    for (final item in itens) {
      total += item.valorVendido;
    }

    return total;
  }

  double get totalLucro {
    double total = 0;

    for (final item in itens) {
      total += item.lucro;
    }

    return total;
  }
}
