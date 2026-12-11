/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Crear y añadir elementos y estilos de un personaje.
[X] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles.
[X] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje.
[X] TODO: Actualizar contador situado en la parte superior derecha.
[X] TODO: Mostrar el mensaje cuando se intenta seleccionar más de los personajes admitidos.
[X] TODO: Mostrar el boton para pasar a la siguiente pantalla.
[X] TODO: Se mantienen los estilos de los elementos seleccionados cuando hacemos scroll.
[X] TODO: Mi código es legible y está bien comentando.
 */
import 'package:flutter/material.dart';
import 'data/data_avatar.dart';
import 'glass_tile_game.dart';

class Opponents extends StatefulWidget {
  final int avatarElegidoId;
  final int numRivales;

  const Opponents({
    super.key,
    required this.avatarElegidoId,
    required this.numRivales,
  });

  @override
  State<Opponents> createState() => _OpponentsState();
}

class _OpponentsState extends State<Opponents> {
  // IDs seleccionados (se conservan al hacer scroll)
  final List<int> _elegidos = [];

  // Filtra los avatares excluyendo el ya elegido
  late final List<Map<String, dynamic>> _rivales = DataAvatar.rawData
      .where((p) => p['id'] != widget.avatarElegidoId)
      .toList();


  // Muestra aviso si se intenta elegir más rivales de los permitidos
  void _avisoLimite() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Solo puedes elegir ${widget.numRivales} rivales'),),
    );
  }

  // Construye la tarjeta de 300x300 de cada rival
  Widget _tarjeta(Map<String, dynamic> p) {
    final int id = p['id'];
    final bool sel = _elegidos.contains(id);

    return GestureDetector(
      // Un toque para seleccionar
      onTap: () {
        if (sel) return;
        if (_elegidos.length < widget.numRivales) {
          setState(() => _elegidos.add(id));
        } else {
          _avisoLimite();
        }
      },
      // Doble toque para quitar selección
      onDoubleTap: () {
        if (sel) {
          setState(() => _elegidos.remove(id));
        }
      },
      child: Container(
        width: 300,
        height: 300,
        margin: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: sel ? const Color.fromRGBO(176, 32, 77, 1) : const Color.fromRGBO(14, 83, 98, 1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            // Imagen de tamaño 160 a la izquierda
            Align(
              alignment: Alignment.bottomLeft,
              child: Image.asset(
                'assets/avatars/avatar_$id.png',
                width: 160,
                height: 160,
              ),
            ),
            // Nombre, apellido y puesto alineados a la derecha con separación 5
            Positioned(
              top: 30,
              right: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "I'm ${p['first_name']}",
                    style: TextStyle(
                      color: Colors.grey[300],
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${p['last_name']}",
                    style: TextStyle(
                      color: Colors.teal[500],
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${p['job_title']}",
                    style: TextStyle(
                      color: Colors.grey[300],
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            // Edad abajo a la derecha con separación 5 y margen inferior 10
            Positioned(
              right: 5,
              bottom: 10,
              child: Text(
                "${p['age']}",
                style: TextStyle(
                  color: Colors.grey[300],
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool completo = _elegidos.length == widget.numRivales;

    return Scaffold(
      backgroundColor: Colors.grey[300],
      // Cabecera con color primario, título centrado, volver y contador
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        centerTitle: true,
        title: const Text('Choose your opponents', style: TextStyle(color: Colors.white),),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text('${_elegidos.length}/${widget.numRivales}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      // Lista horizontal centrada y botón por defecto al completar la selección
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _rivales.length,
              itemBuilder: (context, i) => _tarjeta(_rivales[i]),
            ),
          ),
          const SizedBox(height: 20),
          if (completo)
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => GlassTileGame(avatarElegidoId: widget.avatarElegidoId, numRivales: _elegidos.length,)),
                );
              },
              child: const Text('Here we Go!!!'),
            ),
        ],
      ),
    );
  }
}