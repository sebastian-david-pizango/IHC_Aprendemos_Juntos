import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'modulos.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  final TextEditingController _nombreController = TextEditingController();
  bool _cargando = true;
  String? _nombreGuardado;

  @override
  void initState() {
    super.initState();
    _cargarNombre();
  }

  // Función para cargar el nombre guardado
  Future<void> _cargarNombre() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final nombre = prefs.getString('nombreUsuario');
      
      setState(() {
        _nombreGuardado = nombre;
        _cargando = false;
        if (nombre != null && nombre.isNotEmpty) {
          _nombreController.text = nombre;
        }
      });
    } catch (e) {
      setState(() {
        _cargando = false;
      });
    }
  }

  // Función para guardar el nombre
  Future<void> _guardarNombre(String nombre) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('nombreUsuario', nombre);
    } catch (e) {
      print('Error al guardar nombre: $e');
    }
  }

  // Función para eliminar el nombre guardado (opcional)
  Future<void> _eliminarNombreGuardado() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('nombreUsuario');
      setState(() {
        _nombreGuardado = null;
        _nombreController.clear();
      });
    } catch (e) {
      print('Error al eliminar nombre: $e');
    }
  }

  void _iniciarSesion() async {
    if (_nombreController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, ingresa tu nombre'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Guardar el nombre antes de navegar
    await _guardarNombre(_nombreController.text);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Modulos(
          nombre: _nombreController.text,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Si está cargando, mostrar un indicador
    if (_cargando) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bienvenido'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          // Botón para borrar nombre guardado (opcional)
          if (_nombreGuardado != null && _nombreGuardado!.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('¿Borrar nombre guardado?'),
                    content: Text('Se borrará "${_nombreGuardado}" de la memoria'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () {
                          _eliminarNombreGuardado();
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Nombre borrado'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        },
                        child: const Text('Borrar'),
                      ),
                    ],
                  ),
                );
              },
              tooltip: 'Borrar nombre guardado',
            ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Imagen
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 5,
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'lib/imagenes/logo.jpg',
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.blue.shade100,
                        child: const Icon(
                          Icons.person,
                          size: 80,
                          color: Colors.blue,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Iniciar Sesión',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Mostrar nombre guardado si existe
              if (_nombreGuardado != null && _nombreGuardado!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.info_outline,
                        size: 16,
                        color: Colors.green,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Bienvenido de vuelta, $_nombreGuardado',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 30),
              TextField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: _nombreGuardado != null && _nombreGuardado!.isNotEmpty
                      ? 'Nombre (${_nombreGuardado} guardado)'
                      : 'Nombre',
                  hintText: 'Escribe tu nombre aquí',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _iniciarSesion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Iniciar Sesión',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}