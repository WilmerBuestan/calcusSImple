
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Importa Riverpod
import 'vista/calculadora_vista.dart'; // Importa vista

void main() {
  runApp(
    // Envuelve toda la aplicación en un "ProviderScope"
    // Esto es necesario para que Riverpod funcione
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter MVVM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Llama a Vista
      home: CalculatorView(),
    );
  }
}