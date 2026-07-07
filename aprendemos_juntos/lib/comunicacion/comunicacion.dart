import 'package:flutter/material.dart';
import 'package:aprendemos_juntos/comunicacion/yo.dart';
import 'package:aprendemos_juntos/comunicacion/tu.dart';

class Comunicacion extends StatelessWidget {
  final String nombre;
  
  const Comunicacion({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comunicación'),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Mensaje de bienvenida
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            color: Colors.orange.shade50,
            child: Text(
              '¡Hola, $nombre!',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Grid de 2 módulos (Yo y Tú)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.8,
                children: [
                  _buildCuadrado(
                    context,
                    titulo: 'Yo',
                    imagen: 'lib/imagenes/yo.png',
                    color: Colors.blue,
                    ruta: 'yo',
                    nombre: nombre,
                  ),
                  _buildCuadrado(
                    context,
                    titulo: 'Tú',
                    imagen: 'lib/imagenes/tu.png',
                    color: Colors.green,
                    ruta: 'tu',
                    nombre: nombre,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCuadrado(
    BuildContext context, {
    required String titulo,
    required String imagen,
    required Color color,
    required String ruta,
    required String nombre,
  }) {
    return GestureDetector(
      onTap: () {
        if (ruta == 'yo') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Yo(nombre: nombre),
            ),
          );
        } else if (ruta == 'tu') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Tu(nombre: nombre),
            ),
          );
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
            // Imagen
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  imagen,
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: color.withOpacity(0.2),
                      child: Icon(
                        Icons.image,
                        size: 60,
                        color: color,
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Nombre debajo
            Text(
              titulo,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}