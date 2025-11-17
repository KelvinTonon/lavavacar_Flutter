import 'package:flutter/material.dart';
import 'package:lavacar_app/services/agendamento_service.dart';

class NovoAgendamentoScreen extends StatefulWidget {
  const NovoAgendamentoScreen({super.key});

  @override
  State<NovoAgendamentoScreen> createState() => _NovoAgendamentoScreenState();
}

class _NovoAgendamentoScreenState extends State<NovoAgendamentoScreen> {
  final data = TextEditingController();
  final hora = TextEditingController();
  final descricao = TextEditingController();

  final service = AgendamentoService();

  void salvar() async {
    final ok = await service.criar(
      data.text,
      hora.text,
      descricao.text,
    );

    if (ok) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Erro ao criar")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Novo Agendamento")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: data, decoration: const InputDecoration(labelText: "Data")),
            TextField(controller: hora, decoration: const InputDecoration(labelText: "Hora")),
            TextField(controller: descricao, decoration: const InputDecoration(labelText: "Descrição")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: salvar, child: const Text("Salvar")),
          ],
        ),
      ),
    );
  }
}
