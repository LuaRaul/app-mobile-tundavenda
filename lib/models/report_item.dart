import 'product.dart';

class ReportItem {
  final int? id;

  final Product produto;

  int entrada;

  int resto;

  double lucro;

  ReportItem({
    this.id,
    required this.produto,
    required this.entrada,
    required this.resto,
    this.lucro = 0,
  });

  int get saida => entrada - resto;

  double get valorVendido => saida * produto.precoUnitario;
}
