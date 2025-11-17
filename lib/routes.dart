import 'package:flutter/material.dart';
import 'package:lavacar_app/screens/login_screen.dart';
import 'package:lavacar_app/screens/register_screen.dart';
import 'package:lavacar_app/screens/home_screen.dart';
import 'package:lavacar_app/screens/agendamentos_page.dart';
import 'package:lavacar_app/screens/novo_agendamento_screen.dart';
import 'package:lavacar_app/screens/editar_agendamento_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String agendamentos = '/agendamentos';
  static const String novoAgendamento = '/novo-agendamento';
  static const String editarAgendamento = '/editar-agendamento';

  static Map<String, WidgetBuilder> routes = {
    login: (_) => const LoginScreen(),
    register: (_) => const RegisterScreen(),
    home: (_) => const HomeScreen(),
    agendamentos: (_) => const AgendamentosPage(),
    novoAgendamento: (_) => const NovoAgendamentoScreen(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == editarAgendamento) {
      final args = settings.arguments as Map<String, dynamic>;
      return MaterialPageRoute(
        builder: (_) => EditarAgendamentoScreen(agendamento: args),
      );
    }
    return null;
  }
}
