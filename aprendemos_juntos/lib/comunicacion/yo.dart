import 'package:flutter/material.dart';
import '../widgets/diseno.dart';

class Yo extends StatelessWidget {
  final String nombre;
  
  const Yo({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yo'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            color: Colors.blue.shade50,
            child: Text(
              '¡Hola, $nombre!',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.8,
                children: [
                  _buildSubModulo(
                    context,
                    titulo: 'Acciones',
                    descripcion: 'Verbos y actividades',
                    imagen: 'lib/imagenes/acciones.png',
                    color: Colors.red,
                    ruta: 'acciones',
                    nombre: nombre,
                    prefijo: 'Yo',
                    prefijoEspecial: 'Yo',  // Para acciones
                    tipo: 'acciones',
                  ),
                  _buildSubModulo(
                    context,
                    titulo: 'Emociones',
                    descripcion: 'Sentimientos y estados',
                    imagen: 'lib/imagenes/emociones.png',
                    color: Colors.purple,
                    ruta: 'emociones',
                    nombre: nombre,
                    prefijo: 'Yo',
                    prefijoEspecial: 'Yo me siento',
                    tipo: 'emociones',
                  ),
                  _buildSubModulo(
                    context,
                    titulo: 'Lugares',
                    descripcion: 'Espacios y ubicaciones',
                    imagen: 'lib/imagenes/lugares.png',
                    color: Colors.teal,
                    ruta: 'lugares',
                    nombre: nombre,
                    prefijo: 'Yo',
                    prefijoEspecial: 'Yo quiero ir a',
                    tipo: 'lugares',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubModulo(
    BuildContext context, {
    required String titulo,
    required String descripcion,
    required String imagen,
    required Color color,
    required String ruta,
    required String nombre,
    required String prefijo,
    required String prefijoEspecial,
    required String tipo,
  }) {
    return GestureDetector(
      onTap: () {
        List<Map<String, dynamic>> imagenesIniciales = [];
        
        if (ruta == 'acciones') {
          imagenesIniciales = [
            {'id': 1, 'titulo': 'Corro', 'imagen': 'lib/imagenes/correr.jpg', 'icono': Icons.directions_run, 'color': Colors.red, 'esLocal': false, 'rutaArchivo': null},
            {'id': 2, 'titulo': 'Salto', 'imagen': 'lib/imagenes/saltar.jpg', 'icono': Icons.upgrade, 'color': Colors.red.shade300, 'esLocal': false, 'rutaArchivo': null},
            {'id': 3, 'titulo': 'Como', 'imagen': 'lib/imagenes/comer.jpg', 'icono': Icons.restaurant, 'color': Colors.red.shade600, 'esLocal': false, 'rutaArchivo': null},
            {'id': 4, 'titulo': 'Bebo', 'imagen': 'lib/imagenes/beber.jpg', 'icono': Icons.local_drink, 'color': Colors.red.shade900, 'esLocal': false, 'rutaArchivo': null},
            {'id': 5, 'titulo': 'Duermo', 'imagen': 'lib/imagenes/dormir.jpg', 'icono': Icons.bed, 'color': Colors.red.shade200, 'esLocal': false, 'rutaArchivo': null},
            {'id': 6, 'titulo': 'Leo', 'imagen': 'lib/imagenes/leer.jpg', 'icono': Icons.menu_book, 'color': Colors.red.shade700, 'esLocal': false, 'rutaArchivo': null},
          ];
        } else if (ruta == 'emociones') {
          imagenesIniciales = [
            {'id': 1, 'titulo': 'Alegre', 'imagen': 'lib/imagenes/alegria.jpg', 'icono': Icons.emoji_emotions, 'color': Colors.yellow, 'esLocal': false, 'rutaArchivo': null},
            {'id': 2, 'titulo': 'Triste', 'imagen': 'lib/imagenes/tristeza.jpg', 'icono': Icons.emoji_emotions, 'color': Colors.blue, 'esLocal': false, 'rutaArchivo': null},
            {'id': 3, 'titulo': 'Enojado', 'imagen': 'lib/imagenes/enojo.jpg', 'icono': Icons.emoji_emotions, 'color': Colors.red, 'esLocal': false, 'rutaArchivo': null},
            {'id': 4, 'titulo': 'Asustado', 'imagen': 'lib/imagenes/miedo.jpg', 'icono': Icons.emoji_emotions, 'color': Colors.purple, 'esLocal': false, 'rutaArchivo': null},
            {'id': 5, 'titulo': 'Sorprendido', 'imagen': 'lib/imagenes/sorpresa.jpg', 'icono': Icons.emoji_emotions, 'color': Colors.orange, 'esLocal': false, 'rutaArchivo': null},
            {'id': 6, 'titulo': 'Amoroso', 'imagen': 'lib/imagenes/amor.jpg', 'icono': Icons.favorite, 'color': Colors.pink, 'esLocal': false, 'rutaArchivo': null},
          ];
        } else if (ruta == 'lugares') {
          imagenesIniciales = [
            {'id': 1, 'titulo': 'Casa', 'imagen': 'lib/imagenes/casa.jpg', 'icono': Icons.home, 'color': Colors.teal, 'esLocal': false, 'rutaArchivo': null},
            {'id': 2, 'titulo': 'Escuela', 'imagen': 'lib/imagenes/escuela.jpg', 'icono': Icons.school, 'color': Colors.teal.shade300, 'esLocal': false, 'rutaArchivo': null},
            {'id': 3, 'titulo': 'Parque', 'imagen': 'lib/imagenes/parque.jpg', 'icono': Icons.park, 'color': Colors.green, 'esLocal': false, 'rutaArchivo': null},
            {'id': 4, 'titulo': 'Playa', 'imagen': 'lib/imagenes/playa.jpg', 'icono': Icons.beach_access, 'color': Colors.blue.shade300, 'esLocal': false, 'rutaArchivo': null},
            {'id': 5, 'titulo': 'Mercado', 'imagen': 'lib/imagenes/mercado.jpg', 'icono': Icons.storefront, 'color': Colors.orange.shade300, 'esLocal': false, 'rutaArchivo': null},
            {'id': 6, 'titulo': 'Hospital', 'imagen': 'lib/imagenes/hospital.jpg', 'icono': Icons.local_hospital, 'color': Colors.red.shade300, 'esLocal': false, 'rutaArchivo': null},
          ];
        }
        
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DisenoWidget(
              titulo: titulo,
              nombreUsuario: nombre,
              colorTema: color,
              imagenesIniciales: imagenesIniciales,
              ttsPrefijo: prefijo,
              ttsPrefijoEspecial: prefijoEspecial,
              tipoCategoria: tipo,
              moduloKey: '${prefijo}_${ruta}', 
            ),
          ),
        );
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
                        Icons.image,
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
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}