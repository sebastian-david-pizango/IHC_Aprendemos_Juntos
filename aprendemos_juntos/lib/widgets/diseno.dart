import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'dart:convert';

class DisenoWidget extends StatefulWidget {
  final String titulo;
  final String nombreUsuario;
  final Color colorTema;
  final List<Map<String, dynamic>> imagenesIniciales;
  final Function(String)? onTextoGenerado;
  final String? ttsPrefijo;
  final String? ttsPrefijoEspecial;
  final String? tipoCategoria;
  final String? moduloKey;

  const DisenoWidget({
    super.key,
    required this.titulo,
    required this.nombreUsuario,
    required this.colorTema,
    required this.imagenesIniciales,
    this.onTextoGenerado,
    this.ttsPrefijo,
    this.ttsPrefijoEspecial,
    this.tipoCategoria,
    this.moduloKey,
  });

  @override
  State<DisenoWidget> createState() => _DisenoWidgetState();
}

class _DisenoWidgetState extends State<DisenoWidget> {
  final FlutterTts _flutterTts = FlutterTts();
  
  late List<Map<String, dynamic>> _imagenes;
  List<Map<String, dynamic>> _imagenesEnRectangulo = [];
  
  final TextEditingController _nuevoTextoController = TextEditingController();
  Color _selectedColor = Colors.blue;
  IconData _selectedIcono = Icons.image;
  File? _selectedImageFile;
  bool _isSpeaking = false;
  int _nextId = 1;
  bool _cargando = true;

  String get _storageKey => 'imagenes_${widget.moduloKey ?? widget.titulo}';

  // Mapa de iconos para serializar/deserializar
  static const Map<String, IconData> _iconMap = {
    'image': Icons.image,
    'pets': Icons.pets,
    'wb_sunny': Icons.wb_sunny,
    'nightlight_round': Icons.nightlight_round,
    'home': Icons.home,
    'directions_car': Icons.directions_car,
    'park': Icons.park,
    'local_florist': Icons.local_florist,
    'sports_soccer': Icons.sports_soccer,
    'face': Icons.face,
    'star': Icons.star,
    'favorite': Icons.favorite,
    'emoji_emotions': Icons.emoji_emotions,
    'school': Icons.school,
    'beach_access': Icons.beach_access,
    'storefront': Icons.storefront,
    'local_hospital': Icons.local_hospital,
    'directions_run': Icons.directions_run,
    'upgrade': Icons.upgrade,
    'restaurant': Icons.restaurant,
    'local_drink': Icons.local_drink,
    'bed': Icons.bed,
    'menu_book': Icons.menu_book,
    'place': Icons.place,
  };

  // Obtener nombre del icono para serializar
  String _iconToString(IconData icon) {
    return _iconMap.entries.firstWhere(
      (entry) => entry.value == icon,
      orElse: () => const MapEntry('image', Icons.image),
    ).key;
  }

  // Obtener icono desde nombre
  IconData _stringToIcon(String iconName) {
    return _iconMap[iconName] ?? Icons.image;
  }

  // Obtener color como String
  String _colorToString(Color color) {
    return color.value.toRadixString(16).padLeft(8, '0');
  }

  // Obtener color desde String
  Color _stringToColor(String colorString) {
    return Color(int.parse(colorString, radix: 16));
  }

  @override
  void initState() {
    super.initState();
    _cargarImagenes();
    _initTTS();
  }

  // Cargar imágenes guardadas
  Future<void> _cargarImagenes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? imagenesJson = prefs.getString(_storageKey);
      
      if (imagenesJson != null && imagenesJson.isNotEmpty) {
        List<dynamic> decoded = json.decode(imagenesJson);
        List<Map<String, dynamic>> imagenesGuardadas = decoded.map((item) {
          return {
            'id': item['id'],
            'titulo': item['titulo'],
            'imagen': item['imagen'],
            'icono': _stringToIcon(item['icono']),
            'color': _stringToColor(item['color']),
            'esLocal': item['esLocal'] ?? false,
            'rutaArchivo': item['rutaArchivo'],
          };
        }).toList();
        
        setState(() {
          _imagenes = imagenesGuardadas;
          if (_imagenes.isNotEmpty) {
            _nextId = _imagenes.map((i) => i['id'] as int).reduce((a, b) => a > b ? a : b) + 1;
          }
          _cargando = false;
        });
      } else {
        // Usar imágenes iniciales
        setState(() {
          _imagenes = List.from(widget.imagenesIniciales);
          _nextId = _imagenes.isNotEmpty 
              ? _imagenes.map((i) => i['id'] as int).reduce((a, b) => a > b ? a : b) + 1 
              : 1;
          _cargando = false;
        });
        await _guardarImagenes();
      }
    } catch (e) {
      // Si hay error, usar imágenes iniciales
      setState(() {
        _imagenes = List.from(widget.imagenesIniciales);
        _nextId = _imagenes.isNotEmpty 
            ? _imagenes.map((i) => i['id'] as int).reduce((a, b) => a > b ? a : b) + 1 
            : 1;
        _cargando = false;
      });
    }
  }

  // Guardar imágenes en SharedPreferences
  Future<void> _guardarImagenes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      List<Map<String, dynamic>> imagenesParaGuardar = _imagenes.map((imagen) {
        return {
          'id': imagen['id'],
          'titulo': imagen['titulo'],
          'imagen': imagen['imagen'],
          'icono': _iconToString(imagen['icono']),
          'color': _colorToString(imagen['color']),
          'esLocal': imagen['esLocal'] ?? false,
          'rutaArchivo': imagen['rutaArchivo'],
        };
      }).toList();
      
      String jsonString = json.encode(imagenesParaGuardar);
      await prefs.setString(_storageKey, jsonString);
    } catch (e) {
      print('Error al guardar imágenes: $e');
    }
  }

  // Eliminar imagen permanentemente
  Future<void> _eliminarImagenPermanente(Map<String, dynamic> imagen) async {
    bool estaEnRectangulo = _imagenesEnRectangulo.any((item) => item['id'] == imagen['id']);
    
    setState(() {
      if (estaEnRectangulo) {
        _imagenesEnRectangulo.removeWhere((item) => item['id'] == imagen['id']);
        _notificarTextoGenerado();
      }
      _imagenes.removeWhere((item) => item['id'] == imagen['id']);
    });
    
    await _guardarImagenes();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${imagen['titulo']} eliminado permanentemente ❌'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _nuevoTextoController.dispose();
    super.dispose();
  }

  _initTTS() async {
    await _flutterTts.setLanguage("es-ES");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setVolume(1.0);
    
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _isSpeaking = false;
      });
    });
  }

  Future<void> _speakWithPrefix(String text) async {
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No hay texto para leer'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    
    String textoCompleto = text;
    
    if (widget.ttsPrefijoEspecial != null && widget.ttsPrefijoEspecial!.isNotEmpty) {
      textoCompleto = '${widget.ttsPrefijoEspecial} $text';
    } else if (widget.ttsPrefijo != null && widget.ttsPrefijo!.isNotEmpty) {
      textoCompleto = '${widget.ttsPrefijo} $text';
    }
    
    setState(() {
      _isSpeaking = true;
    });
    
    try {
      await _flutterTts.speak(textoCompleto);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al reproducir: $e'),
          backgroundColor: Colors.red,
        ),
      );
      setState(() {
        _isSpeaking = false;
      });
    }
  }

  Future<void> _speakTextoGenerado() async {
    final texto = _generarTextoConcatenado();
    if (texto.isNotEmpty) {
      await _speakWithPrefix(texto);
    }
  }

  Future<void> _stopSpeaking() async {
    await _flutterTts.stop();
    setState(() {
      _isSpeaking = false;
    });
  }

  void _agregarAlRectangulo(Map<String, dynamic> imagen) {
    bool yaExiste = _imagenesEnRectangulo.any((item) => item['id'] == imagen['id']);
    
    if (yaExiste) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${imagen['titulo']} ya está en el rectángulo'),
          duration: const Duration(seconds: 1),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    
    setState(() {
      _imagenesEnRectangulo.add(imagen);
      _notificarTextoGenerado();
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${imagen['titulo']} agregado ✅'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _notificarTextoGenerado() {
    if (widget.onTextoGenerado != null) {
      final texto = _generarTextoConcatenado();
      widget.onTextoGenerado!(texto);
    }
  }

  void _mostrarOpcionesAgregarImagen() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Agregar nueva imagen',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildOpcion(
                    icon: Icons.photo_library,
                    label: 'Galería',
                    color: widget.colorTema,
                    onTap: () {
                      Navigator.pop(context);
                      _seleccionarImagen(ImageSource.gallery);
                    },
                  ),
                  _buildOpcion(
                    icon: Icons.camera_alt,
                    label: 'Cámara',
                    color: Colors.blue,
                    onTap: () {
                      Navigator.pop(context);
                      _seleccionarImagen(ImageSource.camera);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Cancelar'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOpcion({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 40,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _seleccionarImagen(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        imageQuality: 80,
      );
      
      if (image != null) {
        _selectedImageFile = File(image.path);
        _mostrarDialogoTextoImagen();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al seleccionar imagen: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _mostrarDialogoTextoImagen() {
    _nuevoTextoController.clear();
    _selectedColor = widget.colorTema;
    _selectedIcono = Icons.image;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text('Texto de la imagen'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_selectedImageFile != null)
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: widget.colorTema, width: 2),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          _selectedImageFile!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: _nuevoTextoController,
                    decoration: const InputDecoration(
                      labelText: 'Texto de la imagen',
                      hintText: 'Ej: Elefante',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.text_fields),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Selecciona un color:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: [
                      _buildColorOptionDialog(Colors.blue, setStateDialog),
                      _buildColorOptionDialog(Colors.red, setStateDialog),
                      _buildColorOptionDialog(Colors.green, setStateDialog),
                      _buildColorOptionDialog(Colors.orange, setStateDialog),
                      _buildColorOptionDialog(Colors.purple, setStateDialog),
                      _buildColorOptionDialog(Colors.pink, setStateDialog),
                      _buildColorOptionDialog(Colors.brown, setStateDialog),
                      _buildColorOptionDialog(Colors.teal, setStateDialog),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    _agregarImagenDesdeArchivo();
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.colorTema,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Agregar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildColorOptionDialog(Color color, StateSetter setStateDialog) {
    return GestureDetector(
      onTap: () {
        setStateDialog(() {
          _selectedColor = color;
        });
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: _selectedColor == color ? Colors.black : Colors.transparent,
            width: 3,
          ),
        ),
      ),
    );
  }

  void _agregarImagenDesdeArchivo() async {
    if (_nuevoTextoController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor ingresa un texto para la imagen'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    if (_selectedImageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No hay imagen seleccionada'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    final nuevaImagen = {
      'id': _nextId++,
      'titulo': _nuevoTextoController.text,
      'imagen': _selectedImageFile!.path,
      'icono': _selectedIcono,
      'color': _selectedColor,
      'esLocal': true,
      'rutaArchivo': _selectedImageFile!.path,
    };
    
    setState(() {
      _imagenes.add(nuevaImagen);
    });
    
    await _guardarImagenes();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Imagen "${_nuevoTextoController.text}" agregada ✅'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  // ============= WIDGET DE IMAGEN ADAPTABLE =============
  
  Widget _buildImagenWidget(Map<String, dynamic> imagen, {double? width, double? height}) {
    if (imagen['esLocal'] == true && imagen['rutaArchivo'] != null) {
      return Image.file(
        File(imagen['rutaArchivo']),
        fit: BoxFit.cover,
        width: width,
        height: height,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: imagen['color'].withOpacity(0.2),
            child: Icon(
              imagen['icono'] ?? Icons.image,
              size: 40,
              color: imagen['color'],
            ),
          );
        },
      );
    } else {
      return Image.asset(
        imagen['imagen'],
        fit: BoxFit.cover,
        width: width,
        height: height,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: imagen['color'].withOpacity(0.2),
            child: Icon(
              imagen['icono'] ?? Icons.image,
              size: 40,
              color: imagen['color'],
            ),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_cargando) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.titulo),
          backgroundColor: widget.colorTema,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.titulo),
        backgroundColor: widget.colorTema,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              _isSpeaking ? Icons.stop_circle : Icons.volume_up,
              color: Colors.white,
              size: 28,
            ),
            onPressed: _isSpeaking
                ? _stopSpeaking
                : () {
                    final texto = _generarTextoConcatenado();
                    if (texto.isNotEmpty) {
                      _speakWithPrefix(texto);
                    } else {
                      if (widget.ttsPrefijoEspecial != null && widget.ttsPrefijoEspecial!.isNotEmpty) {
                        _speakWithPrefix(widget.titulo);
                      } else if (widget.ttsPrefijo != null && widget.ttsPrefijo!.isNotEmpty) {
                        _speakWithPrefix(widget.titulo);
                      }
                    }
                  },
            tooltip: _isSpeaking ? 'Detener' : 'Escuchar',
          ),
        ],
      ),
      body: Column(
        children: [
          // Mensaje de bienvenida
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            color: widget.colorTema.withOpacity(0.1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '¡Hola, ${widget.nombreUsuario}! Toca una imagen para agregarla',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: widget.colorTema,
                    ),
                  ),
                ),
                if (widget.ttsPrefijoEspecial != null && widget.ttsPrefijoEspecial!.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: widget.colorTema,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      widget.ttsPrefijoEspecial!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          
          // RECTÁNGULO SUPERIOR
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: widget.colorTema,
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
                  _agregarAlRectangulo(imagen);
                },
                builder: (context, candidateData, rejectedData) {
                  if (_imagenesEnRectangulo.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.touch_app,
                            size: 50,
                            color: Colors.purple,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Toca una imagen abajo para agregarla',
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
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final imagen = _imagenesEnRectangulo[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _imagenesEnRectangulo.removeAt(index);
                            _notificarTextoGenerado();
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${imagen['titulo']} eliminado del rectángulo ❌'),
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
                          child: _buildImagenWidget(imagen),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          
          // TEXTO GENERADO
          if (_imagenesEnRectangulo.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: widget.colorTema.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: widget.colorTema.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Texto generado:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: widget.colorTema,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _isSpeaking ? Icons.stop_circle : Icons.volume_up,
                          color: widget.colorTema,
                          size: 28,
                        ),
                        onPressed: _isSpeaking
                            ? _stopSpeaking
                            : _speakTextoGenerado,
                        tooltip: _isSpeaking ? 'Detener' : 'Escuchar texto',
                      ),
                    ],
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
          
          // BOTÓN LIMPIAR
          if (_imagenesEnRectangulo.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(10),
              child: ElevatedButton.icon(
                onPressed: () {
                  _stopSpeaking();
                  setState(() {
                    _imagenesEnRectangulo.clear();
                    _notificarTextoGenerado();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Todas las imágenes fueron eliminadas del rectángulo'),
                      backgroundColor: Colors.red,
                    ),
                  );
                },
                icon: const Icon(Icons.delete_sweep),
                label: const Text('Limpiar rectángulo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          
          // LISTA INFERIOR DE IMÁGENES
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
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Toca para agregar | X para eliminar permanentemente',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: widget.colorTema,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${_imagenes.length} imágenes',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.9,
                      ),
                      padding: const EdgeInsets.all(10),
                      itemCount: _imagenes.length + 1,
                      itemBuilder: (context, index) {
                        if (index == _imagenes.length) {
                          return _buildBotonAgregar();
                        }
                        
                        final imagen = _imagenes[index];
                        bool estaEnRectangulo = _imagenesEnRectangulo.any((item) => item['id'] == imagen['id']);
                        
                        return Stack(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (!estaEnRectangulo) {
                                  _agregarAlRectangulo(imagen);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('${imagen['titulo']} ya está en el rectángulo'),
                                      duration: const Duration(seconds: 1),
                                      backgroundColor: Colors.orange,
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: estaEnRectangulo ? Colors.grey.shade300 : Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: estaEnRectangulo ? Colors.grey : imagen['color'],
                                    width: estaEnRectangulo ? 1 : 2,
                                  ),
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
                                        child: _buildImagenWidget(imagen),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.symmetric(vertical: 4),
                                        color: estaEnRectangulo ? Colors.grey : imagen['color'],
                                        child: Text(
                                          imagen['titulo'],
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: estaEnRectangulo ? Colors.grey.shade700 : Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            // Botón X para eliminar PERMANENTEMENTE
                            Positioned(
                              top: 2,
                              right: 2,
                              child: GestureDetector(
                                onTap: () {
                                  _eliminarImagenPermanente(imagen);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            // Check si está en el rectángulo
                            if (estaEnRectangulo)
                              Positioned(
                                top: 2,
                                left: 2,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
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

  Widget _buildBotonAgregar() {
    return GestureDetector(
      onTap: _mostrarOpcionesAgregarImagen,
      child: Container(
        decoration: BoxDecoration(
          color: widget.colorTema.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: widget.colorTema,
            width: 2,
            style: BorderStyle.solid,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_circle,
              size: 50,
              color: widget.colorTema,
            ),
            const SizedBox(height: 8),
            Text(
              'Agregar',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: widget.colorTema,
              ),
            ),
            Text(
              'imagen',
              style: TextStyle(
                fontSize: 10,
                color: widget.colorTema.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _generarTextoConcatenado() {
    if (_imagenesEnRectangulo.isEmpty) return '';
    List<dynamic> textos = _imagenesEnRectangulo.map((imagen) => imagen['titulo']).toList();
    return textos.join(' ');
  }
}