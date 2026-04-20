import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'presentation/screens/dashboard_screen.dart';

void main() async {
  // Garante que o Flutter está pronto antes de inicializar pacotes nativos
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o Hive
  await Hive.initFlutter();

  // Abre a caixa 'settings' que nosso TelemetryService vai usar
  await Hive.openBox('settings');

  runApp(const FluxsusApp());
}

class FluxsusApp extends StatelessWidget {
  const FluxsusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fluxsus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Identidade visual (Azul e Verde)
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF005b9f)),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF005b9f),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF005b9f),
          foregroundColor: Colors.white,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}
