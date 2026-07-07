import 'package:flutter/material.dart';
import 'package:aprendemos_juntos/matematicas/matematicas.dart';
import 'package:aprendemos_juntos/comunicacion/comunicacion.dart';
import 'package:aprendemos_juntos/lenguaje/lenguaje.dart';

class Modulos extends StatelessWidget {
  final String nombre;
  
  const Modulos({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 0.9,
          ),
          itemCount: 3,
          itemBuilder: (context, index) {
            final modulos = [
              {
                'titulo': 'Matemáticas',
                'descripcion': 'Aprende números y operaciones',
                'color': Colors.blue,
                'imagen': 'lib/imagenes/matematicas.jpg',
                'ruta': 'matematicas',
              },
              {
                'titulo': 'Lenguaje',
                'descripcion': 'Desarrolla tu comunicación',
                'color': Colors.green,
                'imagen': 'lib/imagenes/lenguaje.jpg',
                'ruta': 'lenguaje',
              },
              {
                'titulo': 'Comunicación',
                'descripcion': 'Expresa tus ideas y sentimientos',
                'color': Colors.orange,
                'imagen': 'lib/imagenes/comunicacion.jpg',
                'ruta': 'comunicacion',
              },
            ];
            
            final modulo = modulos[index];
            return _buildModuloCard(
              context,
              titulo: modulo['titulo'] as String,
              descripcion: modulo['descripcion'] as String,
              color: modulo['color'] as Color,
              imagen: modulo['imagen'] as String,
              ruta: modulo['ruta'] as String,
              nombre: nombre,
            );
          },
        ),
      ),
    );
  }

  Widget _buildModuloCard(
    BuildContext context, {
    required String titulo,
    required String descripcion,
    required Color color,
    required String imagen,
    required String ruta,
    required String nombre,
  }) {
    return GestureDetector(
      onTap: () {
        switch (ruta) {
          case 'matematicas':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Matematicas(nombre: nombre),
              ),
            );
            break;
          case 'lenguaje':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Lenguaje(nombre: nombre),
              ),
            );
            break;
          case 'comunicacion':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Comunicacion(nombre: nombre),
              ),
            );
            break;
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen en cuadrado con bordes redondeados
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  imagen,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: color.withOpacity(0.2),
                      child: Icon(
                        Icons.image_not_supported,
                        size: 40,
                        color: color,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              titulo,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              descripcion,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}