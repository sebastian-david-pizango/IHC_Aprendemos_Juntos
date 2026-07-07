import 'package:flutter/material.dart';
import 'dart:math';

class Matematicas extends StatefulWidget {
  final String nombre;
  
  const Matematicas({super.key, required this.nombre});

  @override
  State<Matematicas> createState() => _MatematicasState();
}

class _MatematicasState extends State<Matematicas> {
  // Regletas disponibles
  final List<Map<String, dynamic>> _regletasDisponibles = [
    {'color': Colors.white, 'nombre': '1', 'valor': 1},
    {'color': Colors.red, 'nombre': '2', 'valor': 2},
    {'color': Colors.lightGreen, 'nombre': '3', 'valor': 3},
    {'color': Colors.pink, 'nombre': '4', 'valor': 4},
    {'color': Colors.yellow, 'nombre': '5', 'valor': 5},
    {'color': Colors.green, 'nombre': '6', 'valor': 6},
    {'color': Colors.black, 'nombre': '7', 'valor': 7},
    {'color': Colors.brown, 'nombre': '8', 'valor': 8},
    {'color': Colors.blue, 'nombre': '9', 'valor': 9},
    {'color': Colors.orange, 'nombre': '10', 'valor': 10},
  ];

  // Regletas en la pizarra
  List<Map<String, dynamic>> _regletasEnPizarra = [];

  // Variables para selección y movimiento
  int? _selectedIndex;
  bool _modoMovimiento = false;

  // Variables para arrastre (solo en modo movimiento)
  int? _draggingIndex;
  Offset _dragStartPos = Offset.zero;
  Offset _dragCurrentPos = Offset.zero;
  bool _isDragging = false;

  // Variables para operaciones
  String _operacionActual = 'suma';
  String _resultadoOperacion = '';
  List<int> _regletasTocandose = [];

  // Medidas base
  final double _unidad = 15;

  // Detectar regletas que se tocan
  void _detectarRegletasTocandose() {
    _regletasTocandose.clear();
    
    if (_regletasEnPizarra.length < 2) {
      _resultadoOperacion = 'Agrega más regletas';
      return;
    }

    for (int i = 0; i < _regletasEnPizarra.length; i++) {
      for (int j = i + 1; j < _regletasEnPizarra.length; j++) {
        var r1 = _regletasEnPizarra[i];
        var r2 = _regletasEnPizarra[j];
        
        Offset pos1 = r1['position'] as Offset;
        Offset pos2 = r2['position'] as Offset;
        Size size1 = _getRegletaSize(r1['valor'] as int, r1['vertical'] as bool);
        Size size2 = _getRegletaSize(r2['valor'] as int, r2['vertical'] as bool);
        
        bool seTocan = !(pos1.dx + size1.width < pos2.dx ||
                         pos2.dx + size2.width < pos1.dx ||
                         pos1.dy + size1.height < pos2.dy ||
                         pos2.dy + size2.height < pos1.dy);
        
        if (seTocan) {
          _regletasTocandose.add(r1['valor'] as int);
          _regletasTocandose.add(r2['valor'] as int);
        }
      }
    }
    
    if (_regletasTocandose.isNotEmpty) {
      _calcularOperacion();
    } else {
      _resultadoOperacion = 'Coloca regletas juntas';
    }
  }

  void _calcularOperacion() {
    if (_regletasTocandose.isEmpty) {
      _resultadoOperacion = 'Coloca regletas juntas';
      return;
    }

    List<int> valores = List.from(_regletasTocandose);
    valores.sort();
    
    int resultado = 0;
    String texto = '';
    
    switch (_operacionActual) {
      case 'suma':
        resultado = valores.reduce((a, b) => a + b);
        texto = '${valores.join(' + ')} = $resultado';
        break;
        
      case 'resta':
        if (valores.length >= 2) {
          int mayor = valores.last;
          int menor = valores.first;
          resultado = mayor - menor;
          texto = '$mayor - $menor = $resultado';
        }
        break;
        
      case 'multiplicacion':
        resultado = valores.reduce((a, b) => a * b);
        texto = '${valores.join(' × ')} = $resultado';
        break;
        
      case 'division':
        if (valores.length >= 2) {
          int mayor = valores.last;
          int menor = valores.first;
          if (mayor % menor == 0) {
            resultado = mayor ~/ menor;
            texto = '$mayor ÷ $menor = $resultado';
          } else {
            double resultadoDouble = mayor / menor;
            texto = '$mayor ÷ $menor = ${resultadoDouble.toStringAsFixed(2)}';
          }
        }
        break;
    }
    
    setState(() {
      _resultadoOperacion = texto;
    });
  }

  @override
  Widget build(BuildContext context) {
    _detectarRegletasTocandose();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matemáticas'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.cleaning_services),
            onPressed: () {
              setState(() {
                _regletasEnPizarra.clear();
                _selectedIndex = null;
                _modoMovimiento = false;
                _draggingIndex = null;
                _isDragging = false;
                _resultadoOperacion = '';
                _regletasTocandose.clear();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Pizarra limpiada 🧹'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
            tooltip: 'Limpiar pizarra',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
            color: Colors.blue.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '¡Hola, ${widget.nombre}! Toca para agregar | Selecciona y usa los botones',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade700,
                  ),
                ),
                if (_modoMovimiento)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'MOVIENDO',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          
          // PIZARRA
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: _modoMovimiento ? Colors.orange : Colors.brown.shade800,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _modoMovimiento 
                        ? Colors.orange.withOpacity(0.3) 
                        : Colors.grey.withOpacity(0.3),
                    spreadRadius: _modoMovimiento ? 4 : 2,
                    blurRadius: _modoMovimiento ? 12 : 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: DragTarget<Map<String, dynamic>>(
                onAccept: (regleta) {
                  // Ya no se usa arrastre para agregar
                },
                builder: (context, candidateData, rejectedData) {
                  if (_regletasEnPizarra.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.touch_app,
                            size: 60,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Toca una regleta abajo para agregarla',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  
                  return SingleChildScrollView(
                    physics: _modoMovimiento 
                        ? const NeverScrollableScrollPhysics() 
                        : const AlwaysScrollableScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      physics: _modoMovimiento 
                          ? const NeverScrollableScrollPhysics() 
                          : const AlwaysScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      child: SizedBox(
                        width: _calcularAnchoPizarra(),
                        height: _calcularAltoPizarra(),
                        child: Stack(
                          children: _regletasEnPizarra.asMap().entries.map((entry) {
                            int index = entry.key;
                            Map<String, dynamic> regleta = entry.value;
                            
                            bool isDragging = _draggingIndex == index && _modoMovimiento;
                            bool isSelected = _selectedIndex == index;
                            bool estaTocando = _regletasTocandose.contains(regleta['valor']);
                            
                            return _buildRegletaEnPizarra(
                              regleta: regleta,
                              index: index,
                              isDragging: isDragging,
                              isSelected: isSelected,
                              estaTocando: estaTocando,
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          
          // RESULTADO DE OPERACIÓN
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.blue),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    _resultadoOperacion.isEmpty ? 'Coloca regletas juntas' : _resultadoOperacion,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          
          // BARRA DE ACCIONES
          if (_selectedIndex != null && _selectedIndex! < _regletasEnPizarra.length)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: _modoMovimiento ? Colors.orange.shade50 : Colors.blue.shade50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.info, color: Colors.blue),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: _regletasEnPizarra[_selectedIndex!]['color'] as Color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'Valor: ${_regletasEnPizarra[_selectedIndex!]['valor']}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: _regletasEnPizarra[_selectedIndex!]['valor'] == 1 ||
                               _regletasEnPizarra[_selectedIndex!]['valor'] == 5 ||
                               _regletasEnPizarra[_selectedIndex!]['valor'] == 7
                            ? Colors.black
                            : Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // Botón Mover
                  IconButton(
                    icon: Icon(
                      _modoMovimiento ? Icons.check : Icons.open_with,
                      color: _modoMovimiento ? Colors.green : Colors.orange,
                    ),
                    onPressed: () {
                      setState(() {
                        _modoMovimiento = !_modoMovimiento;
                        if (!_modoMovimiento) {
                          _draggingIndex = null;
                          _isDragging = false;
                        }
                      });
                      if (_modoMovimiento) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Modo movimiento activado. Arrastra la regleta.'),
                            duration: Duration(seconds: 1),
                            backgroundColor: Colors.orange,
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Modo movimiento desactivado.'),
                            duration: Duration(seconds: 1),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    tooltip: _modoMovimiento ? 'Desactivar movimiento' : 'Activar movimiento',
                  ),
                  IconButton(
                    icon: const Icon(Icons.rotate_right, color: Colors.blue),
                    onPressed: () {
                      setState(() {
                        _regletasEnPizarra[_selectedIndex!]['vertical'] = 
                            !(_regletasEnPizarra[_selectedIndex!]['vertical'] as bool);
                      });
                    },
                    tooltip: 'Girar regleta',
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      _eliminarRegleta(_selectedIndex!);
                    },
                    tooltip: 'Eliminar regleta',
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () {
                      setState(() {
                        _selectedIndex = null;
                        _modoMovimiento = false;
                        _draggingIndex = null;
                        _isDragging = false;
                      });
                    },
                    tooltip: 'Deseleccionar',
                  ),
                ],
              ),
            ),
          
          // REGLETAS DISPONIBLES (con números visibles)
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
                          'Regletas disponibles (toca para agregar)',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${_regletasDisponibles.length} regletas',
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
                        crossAxisCount: 5,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1.2,
                      ),
                      padding: const EdgeInsets.all(8),
                      itemCount: _regletasDisponibles.length,
                      itemBuilder: (context, index) {
                        final regleta = _regletasDisponibles[index];
                        return GestureDetector(
                          onTap: () {
                            _agregarRegleta(regleta);
                          },
                          child: _buildRegletaItem(regleta),
                        );
                      },
                    ),
                  ),
                  
                  // BOTONES DE OPERACIONES
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildBotonOperacion('+', 'suma', Colors.blue),
                        _buildBotonOperacion('-', 'resta', Colors.red),
                        _buildBotonOperacion('×', 'multiplicacion', Colors.purple),
                        _buildBotonOperacion('÷', 'division', Colors.orange),
                      ],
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

  Widget _buildBotonOperacion(String simbolo, String operacion, Color color) {
    bool isSelected = _operacionActual == operacion;
    
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _operacionActual = operacion;
          _detectarRegletasTocandose();
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : Colors.grey.shade200,
        foregroundColor: isSelected ? Colors.white : Colors.grey.shade700,
        minimumSize: const Size(60, 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: isSelected ? 4 : 1,
      ),
      child: Text(
        simbolo,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildRegletaEnPizarra({
    required Map<String, dynamic> regleta,
    required int index,
    required bool isDragging,
    required bool isSelected,
    required bool estaTocando,
  }) {
    int valor = regleta['valor'] as int;
    bool isVertical = regleta['vertical'] as bool;
    Size size = _getRegletaSize(valor, isVertical);
    Color color = regleta['color'] as Color;
    
    Offset position = regleta['position'] as Offset;
    
    if (isDragging && _modoMovimiento) {
      position = _dragCurrentPos;
    }
    
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: GestureDetector(
        onTap: () {
          if (!_modoMovimiento || !_isDragging) {
            setState(() {
              _selectedIndex = _selectedIndex == index ? null : index;
              if (_selectedIndex == null) {
                _modoMovimiento = false;
              }
            });
          }
        },
        onPanStart: (details) {
          if (_modoMovimiento && _selectedIndex == index) {
            setState(() {
              _draggingIndex = index;
              _dragStartPos = regleta['position'] as Offset;
              _dragCurrentPos = regleta['position'] as Offset;
              _isDragging = true;
            });
          }
        },
        onPanUpdate: (details) {
          if (_modoMovimiento && _draggingIndex == index) {
            setState(() {
              _dragCurrentPos = Offset(
                _dragCurrentPos.dx + details.delta.dx,
                _dragCurrentPos.dy + details.delta.dy,
              );
            });
          }
        },
        onPanEnd: (details) {
          if (_modoMovimiento && _draggingIndex != null) {
            setState(() {
              _regletasEnPizarra[index]['position'] = _dragCurrentPos;
              _draggingIndex = null;
              _isDragging = false;
            });
          }
        },
        onPanCancel: () {
          setState(() {
            _draggingIndex = null;
            _isDragging = false;
          });
        },
        child: Container(
          width: size.width,
          height: size.height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: isDragging 
                  ? Colors.blue 
                  : isSelected 
                      ? Colors.green 
                      : estaTocando
                          ? Colors.orange
                          : Colors.grey.shade400,
              width: isDragging ? 3 : isSelected ? 3 : estaTocando ? 2 : 1,
            ),
            boxShadow: isDragging
                ? [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 15,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : isSelected
                ? [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : estaTocando
                ? [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 3,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          // 👈 SIN NÚMERO - Solo color puro como Cuisenaire
        ),
      ),
    );
  }

  void _agregarRegleta(Map<String, dynamic> regleta) {
    double x = 20 + Random().nextDouble() * 200;
    double y = 20 + Random().nextDouble() * 150;
    
    setState(() {
      _regletasEnPizarra.add({
        'color': regleta['color'],
        'nombre': regleta['nombre'],
        'valor': regleta['valor'],
        'position': Offset(x, y),
        'vertical': false,
      });
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Regleta ${regleta['valor']} agregada'),
        duration: const Duration(milliseconds: 500),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _eliminarRegleta(int index) {
    int valor = _regletasEnPizarra[index]['valor'];
    setState(() {
      _regletasEnPizarra.removeAt(index);
      _selectedIndex = null;
      _modoMovimiento = false;
      _draggingIndex = null;
      _isDragging = false;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Regleta $valor eliminada ❌'),
        duration: const Duration(milliseconds: 500),
        backgroundColor: Colors.red,
      ),
    );
  }

  double _calcularAnchoPizarra() {
    if (_regletasEnPizarra.isEmpty) return 500;
    double maxX = 0;
    for (var regleta in _regletasEnPizarra) {
      Offset pos = regleta['position'] as Offset;
      Size size = _getRegletaSize(regleta['valor'] as int, regleta['vertical'] as bool);
      double right = pos.dx + size.width;
      if (right > maxX) maxX = right;
    }
    return maxX + 150;
  }

  double _calcularAltoPizarra() {
    if (_regletasEnPizarra.isEmpty) return 400;
    double maxY = 0;
    for (var regleta in _regletasEnPizarra) {
      Offset pos = regleta['position'] as Offset;
      Size size = _getRegletaSize(regleta['valor'] as int, regleta['vertical'] as bool);
      double bottom = pos.dy + size.height;
      if (bottom > maxY) maxY = bottom;
    }
    return maxY + 150;
  }

  Size _getRegletaSize(int valor, bool isVertical) {
    double base = _unidad * valor;
    double altura = _unidad;
    
    if (isVertical) {
      return Size(altura, base);
    } else {
      return Size(base, altura);
    }
  }

  Widget _buildRegletaItem(Map<String, dynamic> regleta) {
    int valor = regleta['valor'] as int;
    double base = (15 + valor * 4);
    double altura = 30;
    Color color = regleta['color'] as Color;
    
    return Container(
      width: base,
      height: altura,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey.shade300,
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
      child: Center(
        child: Text(
          '$valor',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: _getColorTexto(valor),
          ),
        ),
      ),
    );
  }

  Color _getColorTexto(int valor) {
    if (valor == 1 || valor == 3 || valor == 4 || valor == 5) {
      return Colors.black87;
    }
    return Colors.white;
  }
}