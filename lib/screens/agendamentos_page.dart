import 'package:flutter/material.dart';
import 'package:lavacar_app/routes.dart';
import 'package:lavacar_app/services/agendamento_service.dart';

class AgendamentosPage extends StatefulWidget {
  const AgendamentosPage({super.key});

  @override
  State<AgendamentosPage> createState() => _AgendamentosPageState();
}

class _AgendamentosPageState extends State<AgendamentosPage> {
  final service = AgendamentoService();
  List<dynamic> lista = [];

  @override
  void initState() {
    super.initState();
    carregar();
  }

  void carregar() async {
    final dados = await service.listar();
    setState(() => lista = dados);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agendamentos")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final ok = await Navigator.pushNamed(context, AppRoutes.novoAgendamento);
          if (ok == true) carregar();
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: lista.length,
        itemBuilder: (_, i) {
          final item = lista[i];
          return ListTile(
            title: Text(item["descricao"] ?? ""),
            subtitle: Text("${item["data"]} - ${item["hora"]}"),
            onTap: () async {
              final ok = await Navigator.pushNamed(
                context,
                AppRoutes.editarAgendamento,
                arguments: item,
              );
              if (ok == true) carregar();
            },
          );
        },
      ),
    );
  }
}
