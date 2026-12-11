/*
[X] TODO: Añadir los elementos para desarrollar la interfaz sin estilos.
[X] TODO: Añadir estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Estilo de los campos de entrada cambian cuando tienen el foco.
[X] TODO: Añadir para el primer campo de entrada la validación. Su valor debe tener entre
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el segundo campo de entrada la validación. Su valor debe tener entre
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el tercer campo de entrada la validación. La edad introducida
    debe estar comprendida entre 18 y 100 ambos inclusive.
    El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir funcionalidad al botón.
[X] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
import 'terms_conditions.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Clave para identificar y validar el formulario completo
  final _formKey = GlobalKey<FormState>();
  // Controladores para leer los textos introducidos por el usuario
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _age = TextEditingController();

  // Define el borde normal y el borde inferior cuando el campo recibe el foco
  InputDecoration _borde(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Color de fondo de la pantalla inicial
      backgroundColor: Colors.grey[300],
      body: Center(
        // Permite desplazamiento y evita desbordamientos al abrir el teclado
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(50),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Logo principal de la aplicación
                Image.asset('assets/images/logo.png', width: 250),
                const SizedBox(height: 50),
                // Campo para el nombre con teclado de texto y validación de longitud
                TextFormField(
                  controller: _firstName,
                  keyboardType: TextInputType.name,
                  decoration: _borde('First Name'),
                  validator: (v) {
                    if (v == null || v.trim().length < 3 || v.trim().length > 10) {
                      return 'Entre 3 y 10 caracteres';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                // Campo para el apellido con teclado de texto y validación de longitud
                TextFormField(
                  controller: _lastName,
                  keyboardType: TextInputType.name,
                  decoration: _borde('Last Name'),
                  validator: (v) {
                    if (v == null || v.trim().length < 3 || v.trim().length > 10) {
                      return 'Entre 3 y 10 caracteres';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                // Campo para la edad con teclado numérico y rango entre 18 y 100
                TextFormField(
                  controller: _age,
                  keyboardType: TextInputType.number,
                  decoration: _borde('Age'),
                  validator: (v) {
                    final edad = int.tryParse(v?.trim() ?? '');
                    if (edad == null || edad < 18 || edad > 100) {
                      return 'Edad entre 18 y 100';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                // Botón que valida los datos y navega a Términos y condiciones
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(239, 56, 103, 1),
                  ),
                  icon: const Icon(Icons.gamepad, color: Colors.blue),
                  label: const Text('Go!!', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
                  onPressed: (){
                    if (_formKey.currentState!.validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const TermsConditions()),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}