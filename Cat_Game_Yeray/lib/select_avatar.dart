/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Crear y añadir elementos y estilos de un personaje.
[X] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles.
[X] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje.
[X] TODO: Mostrar el mensaje cuando se selecciona un personaje.
[X] TODO: Funcionalidad del botón de la parte superior derecha.
[X] TODO: Mi código es legible y está bien comentando.
 */
import 'package:flutter/material.dart';
import 'data/data_avatar.dart';
import 'opponents.dart';

class SelectAvatar extends StatefulWidget {
  final int numRivales;

  const SelectAvatar({super.key, required this.numRivales});

  @override
  State<SelectAvatar> createState() => _SelectAvatarState();
}

class _SelectAvatarState extends State<SelectAvatar> {
  // Guarda el id del único avatar seleccionado (null si no hay ninguno)
  int? _idSeleccionado;

  // Construye el círculo de cada personaje con su estado y gestos
  Widget _itemPersonaje(Map<String, dynamic> persona) {
    final int id = persona['id'];
    final String nombre = '${persona['first_name']} ${persona['last_name']}';
    final bool seleccionado = _idSeleccionado == id;

    return GestureDetector(
      // Pulsación larga para seleccionar el avatar y mostrar el mensaje
      onLongPress: () {
        setState(() => _idSeleccionado = id);
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Acabas de suplantar a $nombre'),
          ),
        );
      },
      // Doble toque para retirar la selección si estaba seleccionado
      onDoubleTap: () {
        if (seleccionado) {
          setState(() => _idSeleccionado = null);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: seleccionado
              ? const Color.fromRGBO(176, 32, 77, 1)
              : const Color.fromRGBO(14, 83, 98, 1),
        ),
        alignment: Alignment.center,
        child: Image.asset(
          'assets/avatars/avatar_$id.png',
          width: 64,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      // Cabecera con color de fondo, título centrado, botón atrás y botón sports_mma
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Choose your avatar'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.sports_mma, size: 35, color: Colors.white),
            onPressed: () {
              if (_idSeleccionado != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Opponents(
                      avatarElegidoId: _idSeleccionado!,
                      numRivales: widget.numRivales,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
      // Cuadrícula de avatares con separación 10 y máximo 128 por elemento
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: DataAvatar.rawData.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 128,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemBuilder: (context, index) => _itemPersonaje(DataAvatar.rawData[index]),
        ),
      ),
    );
  }
}