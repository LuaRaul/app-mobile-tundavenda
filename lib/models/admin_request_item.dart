class AdminRequestListItem {
  final int id;
  final String vendedorNome;
  final String tipo;
  final String subtipo;
  final String status;

  final double valor;

  final double valorCarregado;

  final DateTime createdAt;

  const AdminRequestListItem({
    required this.id,
    required this.vendedorNome,
    required this.tipo,
    required this.subtipo,
    required this.status,
    required this.valor,
    required this.valorCarregado,
    required this.createdAt,
  });
}
