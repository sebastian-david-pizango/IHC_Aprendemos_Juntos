import 'package:flutter/material.dart';
import 'package:aprendemos_juntos/matematicas/matematicas.dart';
import 'package:aprendemos_juntos/comunicacion/comunicacion.dart';
import 'package:aprendemos_juntos/lenguaje/lenguaje.dart';

class Modulos extends StatefulWidget {
  final String nombre;
  
  const Modulos({super.key, required this.nombre});

  @override
  State<Modulos> createState() => _ModulosState();
}

class _ModulosState extends State<Modulos> {
  
  // Lista de módulos con sus rutas
  final List<Map<String, dynamic>> _modulos = [
    {
      'titulo': 'Matemáticas',
      'descripcion': 'Aprende números y operaciones',
      'color': Colors.blue,
      'ruta': 'matematicas',
      'imagen': 'lib/imagenes/matematicas.jpg',
    },
    {
      'titulo': 'Lenguaje',
      'descripcion': 'Mejora tu comunicación escrita',
      'color': Colors.green,
      'ruta': 'lenguaje',
      'imagen': 'lib/imagenes/lenguaje.jpg',
    },
    {
      'titulo': 'Comunicación',
      'descripcion': 'Desarrolla habilidades verbales',
      'color': Colors.orange,
      'ruta': 'comunicacion',
      'imagen': 'lib/imagenes/comunicacion.jpg',
    },
  ];

  void _seleccionarModulo(Map<String, dynamic> modulo) {
    // Navegar según el módulo seleccionado
    switch (modulo['ruta']) {
      case 'matematicas':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Matematicas(nombre: widget.nombre),
          ),
        );
        break;
      case 'lenguaje':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Lenguaje(nombre: widget.nombre),
          ),
        );
        break;
      case 'comunicacion':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Comunicacion(nombre: widget.nombre),
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Módulos'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Mensaje de bienvenida
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            color: Colors.blue.shade50,
            child: Text(
              '¡Hola, ${widget.nombre}!',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Grid de módulos
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.9,
                children: List.generate(_modulos.length, (index) {
                  return _buildCuadradoModulo(_modulos[index]);
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCuadradoModulo(Map<String, dynamic> modulo) {
    return GestureDetector(
      onTap: () => _seleccionarModulo(modulo),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen del módulo
            Container(
              width: 120,
              height: 120,
              margin: const EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 4,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  modulo['imagen'],
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: modulo['color'].withOpacity(0.2),
                      child: Icon(
                        Icons.image_not_supported,
                        size: 50,
                        color: modulo['color'],
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              modulo['titulo'],
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: modulo['color'],
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                modulo['descripcion'],
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}