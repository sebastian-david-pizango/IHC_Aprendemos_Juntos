import 'package:flutter/material.dart';

class Matematicas extends StatelessWidget {
  final String nombre;
  
  const Matematicas({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matemáticas'),
      ),
      body: Container(), // Pantalla vacía
    );
  }
}