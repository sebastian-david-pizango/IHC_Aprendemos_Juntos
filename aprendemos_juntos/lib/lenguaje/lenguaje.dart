import 'package:flutter/material.dart';
import 'bucofacial.dart';
import 'pictograma.dart';

class Lenguaje extends StatelessWidget {
  final String nombre;
  
  const Lenguaje({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lenguaje'),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Mensaje de bienvenida
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            color: Colors.green.shade50,
            child: Text(
              '¡Hola, $nombre!',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Grid de dos cuadrados grandes
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: GridView.count(
                crossAxisCount: 2,  // 2 columnas
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.8,  // Hace los cuadrados un poco más altos
                children: [
                  _buildCuadrado(
                    context,
                    titulo: 'Bucofacial',
                    imagen: 'lib/imagenes/bucofacial.jpg',
                    color: Colors.blue,
                    ruta: 'bucofacial',
                    nombre: nombre,
                  ),
                  _buildCuadrado(
                    context,
                    titulo: 'Pictograma',
                    imagen: 'lib/imagenes/pictograma.jpg',
                    color: Colors.purple,
                    ruta: 'pictograma',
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
        // Navegar según la ruta
        if (ruta == 'bucofacial') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Bucofacial(nombre: nombre),
            ),
          );
        } else if (ruta == 'pictograma') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Pictograma(nombre: nombre),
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
            // Cuadrado para la imagen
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
                    // Si no encuentra la imagen, muestra un icono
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