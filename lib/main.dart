import 'package:flutter/material.dart';
import 'screens/consulta_paises_screen.dart';

void main() {
  runApp(const AplicacionPaises());
}

class AplicacionPaises extends StatelessWidget {
  const AplicacionPaises({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Consulta de países',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B87)),
        useMaterial3: true,
      ),
      home: const ConsultaPaisesScreen(),
    );
  }
}
