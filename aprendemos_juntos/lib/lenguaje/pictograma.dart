import 'package:flutter/material.dart';
import 'package:aprendemos_juntos/widgets/diseno.dart';  

class Pictograma extends StatelessWidget {
  final String nombre;
  
  const Pictograma({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return DisenoWidget(  
      titulo: 'Pictograma',
      nombreUsuario: nombre,
      colorTema: Colors.purple,
      imagenesIniciales: [
        {
          'id': 1,
          'titulo': 'Perro',
          'imagen': 'lib/imagenes/perro.jpg',
          'icono': Icons.pets,
          'color': Colors.brown,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 2,
          'titulo': 'Gato',
          'imagen': 'lib/imagenes/gato.jpg',
          'icono': Icons.pets,
          'color': Colors.orange,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 3,
          'titulo': 'Sol',
          'imagen': 'lib/imagenes/sol.jpg',
          'icono': Icons.wb_sunny,
          'color': Colors.yellow,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 4,
          'titulo': 'Luna',
          'imagen': 'lib/imagenes/luna.jpg',
          'icono': Icons.nightlight_round,
          'color': Colors.indigo,
          'esLocal': false,
          'rutaArchivo': null,
        },
      ],
    );
  }
}