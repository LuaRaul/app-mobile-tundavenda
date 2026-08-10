import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'screens/splash_screen.dart';

import 'services/database_service.dart';
import 'services/auth_service.dart';
import 'core/di/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('pt_PT', null);

  // PRIMEIRO regista todas as dependências
  await setupLocator();

  // DEPOIS inicializa a base de dados
  await DatabaseService.instance.database;

  // Cria administrador padrão
  final auth = AuthService();
  await auth.createDefaultAdmin();

  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,

      home: SplashScreen(),
    );
  }
}
