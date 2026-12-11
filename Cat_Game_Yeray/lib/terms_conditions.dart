/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras.
[X] TODO: El botón aparece cuando el usuario lee el contenido completo del texto.
[X] TOOD: Funcionalidad del slider.
[X] TODO: Mi código es legible y está bien comentando.
 */
import 'package:flutter/material.dart';
import 'package:flutter_lorem/flutter_lorem.dart';
import 'data/data_avatar.dart';
import 'select_avatar.dart';

class TermsConditions extends StatefulWidget {
  const TermsConditions({super.key});

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  // Controlador del scroll para detectar cuándo se llega al final del texto
  final _scroll = ScrollController();
  // Genera el texto de términos y condiciones con 10 párrafos y 1000 palabras
  final _texto = lorem(paragraphs: 10, words: 1000);
  // Controla si el usuario ha llegado al final para mostrar el botón
  bool _alFinal = false;
  // Almacena el número de rivales seleccionado en el slider
  double _rivales = 1;

  @override
  void initState() {
    super.initState();
    // Escucha el scroll y marca _alFinal cuando se alcanza el máximo desplazamiento
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent) {
        setState(() => _alFinal = true);
      }
    });
  }

  @override
  void dispose() {
    // Libera el controlador del scroll al salir de la pantalla
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Calcula el máximo de rivales según los datos disponibles
    final int maxRivales =
    (DataAvatar.rawData.length - 1) > 1 ? (DataAvatar.rawData.length - 1) : 1;
    if (_rivales > maxRivales) _rivales = maxRivales.toDouble();

    return Scaffold(
      backgroundColor: Colors.grey[300],
      // Cabecera con color de fondo, título centrado y botón de retroceso
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        centerTitle: true,
        title: const Text(
          'Terminos y condiciones',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // Muestra el botón con icono gamepad solo al llegar al final del texto
          if (_alFinal)
            IconButton(
              icon: const Icon(
                Icons.gamepad,
                color: Color.fromRGBO(239, 56, 103, 1),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SelectAvatar(numRivales: _rivales.toInt()),
                  ),
                );
              },
            ),
        ],
      ),
      // Cuerpo principal con margen interior y disposición vertical
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Área desplazable con el texto de términos y condiciones
            Expanded(
              child: SingleChildScrollView(
                controller: _scroll,
                child: Text(_texto),
              ),
            ),
            // Muestra el valor entero actual del número de rivales
            Text('${_rivales.toInt()}'),
            // Fila con icono de grupo y slider para elegir el número de rivales
            Row(
              children: [
                const Icon(Icons.group),
                Expanded(
                  child: Slider(
                    value: _rivales,
                    min: 1,
                    max: maxRivales.toDouble(),
                    onChanged: (v) => setState(() => _rivales = v),
                    activeColor: const Color.fromRGBO(14, 83, 98, 1),
                    inactiveColor: const Color.fromRGBO(176, 32, 77, 1),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}