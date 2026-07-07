import 'package:flutter/material.dart';
import 'package:aprendemos_juntos/widgets/diseno.dart';  

class Bucofacial extends StatelessWidget {
  final String nombre;
  
  const Bucofacial({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return DisenoWidget(  
      titulo: 'Bucofacial',
      nombreUsuario: nombre,
      colorTema: Colors.blue,
      imagenesIniciales: [
        {
          'id': 1,
          'titulo': 'Labios',
          'imagen': 'lib/imagenes/labios.jpg',
          'icono': Icons.face,
          'color': Colors.pink,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 2,
          'titulo': 'Dientes',
          'imagen': 'lib/imagenes/dientes.jpg',
          'icono': Icons.face,
          'color': const Color.fromARGB(255, 107, 243, 17),
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 3,
          'titulo': 'Lengua',
          'imagen': 'lib/imagenes/lengua.jpg',
          'icono': Icons.face,
          'color': Colors.red,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 4,
          'titulo': 'Mejillas',
          'imagen': 'lib/imagenes/mejillas.jpg',
          'icono': Icons.face,
          'color': Colors.orange,
          'esLocal': false,
          'rutaArchivo': null,
        },
      ],
    );
  }
}