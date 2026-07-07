import 'package:flutter/material.dart';
import '../widgets/diseno.dart';

class Emociones extends StatelessWidget {
  final String nombre;
  
  const Emociones({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return DisenoWidget(
      titulo: 'Emociones',
      nombreUsuario: nombre,
      colorTema: Colors.purple,
      imagenesIniciales: [
        {
          'id': 1,
          'titulo': 'Alegría',
          'imagen': 'lib/imagenes/alegria.jpg',
          'icono': Icons.emoji_emotions,
          'color': Colors.yellow,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 2,
          'titulo': 'Tristeza',
          'imagen': 'lib/imagenes/tristeza.jpg',
          'icono': Icons.emoji_emotions,
          'color': Colors.blue,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 3,
          'titulo': 'Enojo',
          'imagen': 'lib/imagenes/enojo.jpg',
          'icono': Icons.emoji_emotions,
          'color': Colors.red,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 4,
          'titulo': 'Miedo',
          'imagen': 'lib/imagenes/miedo.jpg',
          'icono': Icons.emoji_emotions,
          'color': Colors.purple,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 5,
          'titulo': 'Sorpresa',
          'imagen': 'lib/imagenes/sorpresa.jpg',
          'icono': Icons.emoji_emotions,
          'color': Colors.orange,
          'esLocal': false,
          'rutaArchivo': null,
        },
       
      ],
    );
  }
}