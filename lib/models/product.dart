class Product {
  final int? id;

  final String nome;

  final String tipo;

  final double precoUnitario;

  final bool ativo;

  Product({
    this.id,
    required this.nome,
    required this.tipo,
    required this.precoUnitario,
    this.ativo = true,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      nome: json['nome'],
      tipo: json['tipo'],
      precoUnitario: double.parse(json['preco_unitario'].toString()),
      ativo: json['ativo'] == 1 || json['ativo'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'tipo': tipo,
      'preco_unitario': precoUnitario,
      'ativo': ativo,
    };
  }
}
