import 'package:flutter/material.dart';

class Comunicacion extends StatelessWidget {
  final String nombre;
  
  const Comunicacion({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comunicación'),
      ),
      body: Container(), // Pantalla vacía
    );
  }
}