class Agendamento {
  final int id;
  final String data;
  final String hora;
  final String descricao;

  Agendamento({
    required this.id,
    required this.data,
    required this.hora,
    required this.descricao,
  });

  factory Agendamento.fromJson(Map<String, dynamic> json) {
    return Agendamento(
      id: json['id'],
      data: json['data'],
      hora: json['hora'],
      descricao: json['descricao'] ?? '',
    );
  }
}
