String formatCurrency(double amount) {
  final formatted = amount.toStringAsFixed(2).replaceAll('.', ',');
  return '$formatted Kz';
}

String formatCurrencyWithLabel(String label, double amount) {
  return '$label ${formatCurrency(amount)}';
}
