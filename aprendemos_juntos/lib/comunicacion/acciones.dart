import 'package:flutter/material.dart';
import '../widgets/diseno.dart';

class Acciones extends StatelessWidget {
  final String nombre;
  
  const Acciones({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return DisenoWidget(
      titulo: 'Acciones',
      nombreUsuario: nombre,
      colorTema: Colors.red,
      imagenesIniciales: [
        {
          'id': 1,
          'titulo': 'Correr',
          'imagen': 'lib/imagenes/correr.jpg',
          'icono': Icons.directions_run,
          'color': Colors.red,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 2,
          'titulo': 'Saltar',
          'imagen': 'lib/imagenes/saltar.jpg',
          'icono': Icons.upgrade,
          'color': Colors.red.shade300,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 3,
          'titulo': 'Comer',
          'imagen': 'lib/imagenes/comer.jpg',
          'icono': Icons.restaurant,
          'color': Colors.red.shade600,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 4,
          'titulo': 'Beber',
          'imagen': 'lib/imagenes/beber.jpg',
          'icono': Icons.local_drink,
          'color': Colors.red.shade900,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 5,
          'titulo': 'Dormir',
          'imagen': 'lib/imagenes/dormir.jpg',
          'icono': Icons.bed,
          'color': Colors.red.shade200,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 6,
          'titulo': 'Leer',
          'imagen': 'lib/imagenes/leer.jpg',
          'icono': Icons.menu_book,
          'color': Colors.red.shade700,
          'esLocal': false,
          'rutaArchivo': null,
        },
      ],
    );
  }
}