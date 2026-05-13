import 'package:flutter/material.dart';

class Pictograma extends StatefulWidget {
  final String nombre;
  
  const Pictograma({super.key, required this.nombre});

  @override
  State<Pictograma> createState() => _PictogramaState();
}

class _PictogramaState extends State<Pictograma> {
  // Lista de imágenes disponibles para arrastrar
  final List<Map<String, dynamic>> _imagenes = [
    {
      'id': 1,
      'titulo': 'Perro',
      'imagen': 'lib/imagenes/perro.jpg',
      'icono': Icons.pets,
      'color': Colors.brown,
    },
    {
      'id': 2,
      'titulo': 'Gato',
      'imagen': 'lib/imagenes/gato.jpg',
      'icono': Icons.pets,
      'color': Colors.orange,
    },
    {
      'id': 3,
      'titulo': 'Sol',
      'imagen': 'lib/imagenes/sol.jpg',
      'icono': Icons.wb_sunny,
      'color': Colors.yellow,
    },
    {
      'id': 4,
      'titulo': 'Luna',
      'imagen': 'lib/imagenes/luna.jpg',
      'icono': Icons.nightlight_round,
      'color': Colors.indigo,
    },
    {
      'id': 5,
      'titulo': 'Casa',
      'imagen': 'lib/imagenes/casa.jpg',
      'icono': Icons.home,
      'color': Colors.green,
    },
    {
      'id': 6,
      'titulo': 'Auto',
      'imagen': 'lib/imagenes/auto.jpg',
      'icono': Icons.directions_car,
      'color': Colors.red,
    },
  ];

  // Lista de imágenes dentro del rectángulo
  List<Map<String, dynamic>> _imagenesEnRectangulo = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pictograma'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Mensaje de bienvenida
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            color: Colors.purple.shade50,
            child: Text(
              '¡Hola, ${widget.nombre}! Arrastra imágenes al rectángulo (toca dentro para eliminar)',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Rectángulo para múltiples imágenes
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.purple,
                  width: 3,
                  style: BorderStyle.solid,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: DragTarget<Map<String, dynamic>>(
                onAccept: (imagen) {
                  setState(() {
                    _imagenesEnRectangulo.add(imagen);
                  });
                  // Mostrar mensaje de confirmación
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${imagen['titulo']} agregado'),
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                builder: (context, candidateData, rejectedData) {
                  if (_imagenesEnRectangulo.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.arrow_downward,
                            size: 50,
                            color: Colors.purple,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Arrastra imágenes aquí',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  
                  return GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1.0,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: _imagenesEnRectangulo.length,
                    itemBuilder: (context, index) {
                      final imagen = _imagenesEnRectangulo[index];
                      return GestureDetector(
                        onTap: () {
                          // Eliminar la imagen al tocarla
                          setState(() {
                            _imagenesEnRectangulo.removeAt(index);
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${imagen['titulo']} eliminado'),
                              duration: const Duration(seconds: 1),
                              backgroundColor: Colors.red,
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: imagen['color'],
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              imagen['imagen'],
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: imagen['color'].withOpacity(0.2),
                                  child: Icon(
                                    imagen['icono'],
                                    size: 40,
                                    color: imagen['color'],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          
          // Texto concatenado sin comas ni "y"
          if (_imagenesEnRectangulo.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.purple.shade200,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Texto generado:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      _generarTextoConcatenado(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          
          // Botón para limpiar todas las imágenes
          if (_imagenesEnRectangulo.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(10),
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _imagenesEnRectangulo.clear();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Todas las imágenes fueron eliminadas'),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
                icon: const Icon(Icons.delete_sweep),
                label: const Text('Limpiar todas'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          
          // Imágenes arrastrables en la parte inferior
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Arrastra estas imágenes al rectángulo',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 3,
                      padding: const EdgeInsets.all(10),
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      children: _imagenes.map((imagen) {
                        return Draggable<Map<String, dynamic>>(
                          data: imagen,
                          feedback: Material(
                            elevation: 5,
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 2,
                                    blurRadius: 5,
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  imagen['imagen'],
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: imagen['color'].withOpacity(0.3),
                                      child: Icon(
                                        imagen['icono'],
                                        size: 40,
                                        color: imagen['color'],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.3,
                            child: _buildImagenItem(imagen),
                          ),
                          child: _buildImagenItem(imagen),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Función para generar texto concatenado sin comas ni "y"
  String _generarTextoConcatenado() {
    if (_imagenesEnRectangulo.isEmpty) return '';
    
    List<dynamic> textos = _imagenesEnRectangulo.map((imagen) => imagen['titulo']).toList();
    
    // Solo une las palabras con espacio
    return textos.join(' ');
  }

  Widget _buildImagenItem(Map<String, dynamic> imagen) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                imagen['imagen'],
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: imagen['color'].withOpacity(0.2),
                    child: Icon(
                      imagen['icono'],
                      size: 40,
                      color: imagen['color'],
                    ),
                  );
                },
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 4),
              color: imagen['color'],
              child: Text(
                imagen['titulo'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}