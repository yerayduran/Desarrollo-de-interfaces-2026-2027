/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Crear el layout correspondiente para mostrar todos los elementos que se observan sin funcionalidad.
[X] TODO: Añadir funcionalidad para que un cristal por fila sea fragil o resistente.
[X] TODO: Actualizar el foco y resaltar la siguiente fila a saltar.
[X] TODO: Calcular el número de intentos.
[X] TODO: Actualizar el número de intentos según vayamos errando.
[X] TODO: Mostrar mensaje cuando perdemos.
[X] TODO: Navegar a la pantalla winner.dart si ganamos.
[X] TODO: Mi código es legible y está bien comentando.
 */

import 'dart:math';
import 'package:flutter/material.dart';
import 'winner.dart';

class GlassTileGame extends StatefulWidget {
  final int avatarElegidoId;
  final int numRivales;

  const GlassTileGame({
    super.key,
    required this.avatarElegidoId,
    required this.numRivales,
  });

  @override
  State<GlassTileGame> createState() => _GlassTileGameState();
}

class _GlassTileGameState extends State<GlassTileGame> {
  final int _filas = 8;
  final Random _random = Random();

  // Guarda qué columna (0 o 1) es sólida en cada fila
  late List<int> _solidos;

  // Guarda si un cristal frágil se ha roto (blanco)
  late List<List<bool>> _rotos;

  int _filaActual = 0; // Fila donde toca saltar (0 = arriba)
  late int _vidas;
  bool _perdio = false;

  @override
  void initState() {
    super.initState();
    // 1 cristal sólido por fila
    _solidos = List.generate(_filas, (_) => _random.nextInt(2));
    // Ningún cristal roto al inicio
    _rotos = List.generate(_filas, (_) => [false, false]);
    // Intentos aleatorios entre 1 y el total de rivales
    final int maxRivales = widget.numRivales < 1 ? 1 : widget.numRivales;
    _vidas = 1 + _random.nextInt(maxRivales);
  }

  void _saltar(int fila, int col) {
    if (_perdio || fila != _filaActual) return;

    if (_solidos[fila] == col) {
      // Cristal sólido: avanza a la siguiente fila
      setState(() => _filaActual++);

      if (_filaActual == _filas) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Winner()),
        );
      }
    } else {
      // Cristal frágil: se pone blanco, resta 1 vida y vuelve al inicio
      setState(() {
        _rotos[fila][col] = true;
        _vidas--;
        _filaActual = 0;
        if (_vidas <= 0) {
          _vidas = 0;
          _perdio = true;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // Tamaño adaptable restando 50 de margen a cada lado
    final double anchoCristal = ((size.width - 100 - 12) / 2).clamp(60, 200);
    final double altoCristal = ((size.height - 230) / _filas).clamp(35, 65);

    return Scaffold(
      backgroundColor: Colors.grey[300],
      // Cabecera con color primario, título centrado y volver
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Glass Tile games'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(height: 8),
          // 8 filas de 2 cristales
          Column(
            children: List.generate(_filas, (fila) {
              final bool tocaSaltarAqui = !_perdio && fila == _filaActual;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(2, (col) {
                    final bool roto = _rotos[fila][col];

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: SizedBox(
                        width: anchoCristal,
                        height: altoCristal,
                        child: TextButton(
                          onPressed: tocaSaltarAqui ? () => _saltar(fila, col) : null,
                          style: TextButton.styleFrom(
                            backgroundColor: roto ? Colors.white : Colors.grey[500],
                            disabledBackgroundColor:
                            roto ? Colors.grey[200] : Colors.grey[500],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(
                                color: tocaSaltarAqui ? Colors.red : Colors.black87,
                                width: tocaSaltarAqui ? 2.5 : 1,
                              ),
                            ),
                          ),
                          child: const SizedBox.shrink(),
                        ),
                      ),
                    );
                  }),
                ),
              );
            }),
          ),

          // Parte inferior: avatar, intentos y "Looser" si pierde
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/avatars/avatar_${widget.avatarElegidoId}.png',
                  width: 32,
                  height: 32,
                ),
                const SizedBox(width: 12),

                if (_vidas > 0)
                  Text(
                    '$_vidas',
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                if (_vidas == 0)
                  const Text('Looser', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.red),),
                const SizedBox(width: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}