import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/personajes_provider.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final provider = PersonajesProvider();

  await provider.inicializar();

  runApp(
    ChangeNotifierProvider.value(
      value: provider,
      child: const DragonBallApp(),
    ),
  );
}

class DragonBallApp extends StatelessWidget {
  const DragonBallApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PersonajesProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dragon Ball API',
      themeMode: provider.temaOscuro ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF101018),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
