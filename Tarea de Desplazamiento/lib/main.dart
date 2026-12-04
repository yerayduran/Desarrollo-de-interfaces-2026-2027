import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TareaDesplazamientoApp());
}

class TareaDesplazamientoApp extends StatelessWidget {
  const TareaDesplazamientoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tarea de Desplazamiento',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
