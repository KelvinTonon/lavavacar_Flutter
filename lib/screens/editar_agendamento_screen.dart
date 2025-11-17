import 'package:flutter/material.dart';
import 'package:lavacar_app/services/agendamento_service.dart';

class EditarAgendamentoScreen extends StatefulWidget {
  final Map<String, dynamic> agendamento;

  const EditarAgendamentoScreen({super.key, required this.agendamento});

  @override
  State<EditarAgendamentoScreen> createState() =>
      _EditarAgendamentoScreenState();
}

class _EditarAgendamentoScreenState extends State<EditarAgendamentoScreen> {
  late TextEditingController data;
  late TextEditingController hora;
  late TextEditingController descricao;

  final service = AgendamentoService();

  @override
  void initState() {
    super.initState();
    data = TextEditingController(text: widget.agendamento["data"]);
    hora = TextEditingController(text: widget.agendamento["hora"]);
    descricao = TextEditingController(text: widget.agendamento["descricao"]);
  }

  void salvar() async {
    final id = widget.agendamento["id"];

    final ok = await service.editar(
      id,
      data.text,
      hora.text,
      descricao.text,
    );

    if (ok) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Erro ao editar")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Editar Agendamento")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(decoration: const InputDecoration(labelText: "Data"), controller: data),
            TextField(decoration: const InputDecoration(labelText: "Hora"), controller: hora),
            TextField(decoration: const InputDecoration(labelText: "Descrição"), controller: descricao),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: salvar, child: const Text("Salvar")),
          ],
        ),
      ),
    );
  }
}
