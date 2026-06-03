class User {
  final int? id;

  final String nome;
  final String telefone;
  final String email;

  final String tipo;

  User({
    this.id,
    required this.nome,
    required this.telefone,
    required this.email,
    required this.tipo,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      nome: json['nome'],
      telefone: json['telefone'],
      email: json['email'],
      tipo: json['tipo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'telefone': telefone,
      'email': email,
      'tipo': tipo,
    };
  }
}
