class CashReport {
  double dinheiroMao;

  double tpa;

  CashReport({this.dinheiroMao = 0, this.tpa = 0});

  double get totalCaixa => dinheiroMao + tpa;
}
