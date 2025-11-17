import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:lavacar_app/core/constants.dart';
import 'package:lavacar_app/services/api_service.dart';
import 'package:lavacar_app/models/agendamento.dart';

class AgendamentoService {
  Future<List<Agendamento>> listar() async {
    final token = await ApiService.getToken();

    final res = await http.get(
      Uri.parse('$baseUrl/agendamentos'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (res.statusCode == 200) {
      final List dados = jsonDecode(res.body);
      return dados.map((e) => Agendamento.fromJson(e)).toList();
    } else {
      throw Exception("Erro ao carregar agendamentos");
    }
  }

  Future<bool> criar(String data, String hora, String descricao) async {
  final token = await ApiService.getToken();

  final res = await http.post(
    Uri.parse('$baseUrl/agendamentos'),
    headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json', 
    },
    body: jsonEncode({
      "data": data,
      "hora": hora,
      "descricao": descricao,
    }),
  );

  return res.statusCode == 201;
}


  Future<bool> editar(int id, String data, String hora, String descricao) async {
    final token = await ApiService.getToken();

    final res = await http.put(
      Uri.parse('$baseUrl/agendamentos/$id'),
      headers: {'Authorization': 'Bearer $token'},
      body: {
        "data": data,
        "hora": hora,
        "descricao": descricao,
      },
    );

    return res.statusCode == 200;
  }
}
