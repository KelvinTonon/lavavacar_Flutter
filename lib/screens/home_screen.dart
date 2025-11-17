import 'package:flutter/material.dart';
import 'package:lavacar_app/routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lavacar")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, AppRoutes.agendamentos),
          child: const Text("Meus Agendamentos"),
        ),
      ),
    );
  }
}
