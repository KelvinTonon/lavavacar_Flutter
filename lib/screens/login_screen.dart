import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lavacar_app/core/constants.dart';
import 'package:lavacar_app/services/api_service.dart';
import 'package:lavacar_app/routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final senha = TextEditingController();

  void login() async {
    final res = await http.post(
      Uri.parse("$baseUrl/login"),
      body: {
        "email": email.text,
        "password": senha.text,
      },
    );

    final body = jsonDecode(res.body);

    if (res.statusCode == 200 && body["token"] != null) {
      await ApiService.saveToken(body["token"]);
      Navigator.pushNamed(context, AppRoutes.home);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(body["message"] ?? "Erro ao fazer login")),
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
            TextField(controller: email, decoration: InputDecoration(labelText: "Email")),
            TextField(controller: senha, decoration: InputDecoration(labelText: "Senha"), obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: login, child: const Text("Entrar")),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.register),
              child: const Text("Criar conta"),
            ),
          ],
        ),
      ),
    );
  }
}
