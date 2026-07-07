import 'package:flutter/material.dart';
import '../widgets/diseno.dart';

class Lugares extends StatelessWidget {
  final String nombre;
  
  const Lugares({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return DisenoWidget(
      titulo: 'Lugares',
      nombreUsuario: nombre,
      colorTema: Colors.teal,
      imagenesIniciales: [
        {
          'id': 1,
          'titulo': 'Casa',
          'imagen': 'lib/imagenes/casa.jpg',
          'color': Colors.teal,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 2,
          'titulo': 'Escuela',
          'imagen': 'lib/imagenes/escuela.jpg',
          'icono': Icons.school,
          'color': Colors.teal.shade300,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 3,
          'titulo': 'Parque',
          'imagen': 'lib/imagenes/parque.jpg',
          'icono': Icons.park,
          'color': Colors.green,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 4,
          'titulo': 'Playa',
          'imagen': 'lib/imagenes/playa.jpg',
          'icono': Icons.beach_access,
          'color': Colors.blue.shade300,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 5,
          'titulo': 'Mercado',
          'imagen': 'lib/imagenes/mercado.png',
          'icono': Icons.storefront,
          'color': Colors.orange.shade300,
          'esLocal': false,
          'rutaArchivo': null,
        },
        {
          'id': 6,
          'titulo': 'Hospital',
          'imagen': 'lib/imagenes/hospital.jpg',
          'icono': Icons.local_hospital,
          'color': Colors.red.shade300,
          'esLocal': false,
          'rutaArchivo': null,
        },
      ],
    );
  }
}