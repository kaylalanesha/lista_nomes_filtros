class Contacto {
  final String id;
  final String nome;
  final String apelido;
  final String email;
  final String profissao;
  final int idade;
  final String contacto;

  const Contacto({
    required this.id,
    required this.nome,
    required this.apelido,
    required this.email,
    required this.profissao,
    required this.idade,
    required this.contacto,
  });

  String get nomeCompleto => '$nome $apelido';

  String get iniciais =>
      '${nome.isNotEmpty ? nome[0].toUpperCase() : ''}'
          '${apelido.isNotEmpty ? apelido[0].toUpperCase() : ''}';

  bool matchesQuery(String query) {
    final q = query.toLowerCase();
    return nome.toLowerCase().contains(q) ||
        apelido.toLowerCase().contains(q) ||
        email.toLowerCase().contains(q) ||
        profissao.toLowerCase().contains(q) ||
        contacto.toLowerCase().contains(q) ||
        idade.toString().contains(q);
  }

  Contacto copyWith({
    String? id,
    String? nome,
    String? apelido,
    String? email,
    String? profissao,
    int? idade,
    String? contacto,
  }) {
    return Contacto(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      apelido: apelido ?? this.apelido,
      email: email ?? this.email,
      profissao: profissao ?? this.profissao,
      idade: idade ?? this.idade,
      contacto: contacto ?? this.contacto,
    );
  }

  @override
  String toString() =>
      'Contacto(id: $id, nome: $nomeCompleto, email: $email)';
}