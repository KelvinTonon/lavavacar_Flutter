import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lavacar_app/core/constants.dart';
import 'package:lavacar_app/routes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nome = TextEditingController();
  final email = TextEditingController();
  final senha = TextEditingController();

  void registrar() async {
    final res = await http.post(
      Uri.parse("$baseUrl/register"),
      body: {
        "name": nome.text,
        "email": email.text,
        "password": senha.text,
      },
    );

    if (res.statusCode == 201) {
      Navigator.pushNamed(context, AppRoutes.login);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Erro ao registrar")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: nome, decoration: const InputDecoration(labelText: "Nome")),
            TextField(controller: email, decoration: const InputDecoration(labelText: "E-mail")),
            TextField(controller: senha, decoration: const InputDecoration(labelText: "Senha"), obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: registrar, child: const Text("Cadastrar")),
          ],
        ),
      ),
    );
  }
}
