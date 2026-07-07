import 'package:flutter/material.dart';
import 'pantallas/inicio.dart';  // Importa tu pantalla inicio

void main() {
  runApp(const MyApp());
    WidgetsApp.debugAllowBannerOverride = false;  

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App',
      debugShowCheckedModeBanner: false,  

      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const Inicio(),  

    );
  }
}