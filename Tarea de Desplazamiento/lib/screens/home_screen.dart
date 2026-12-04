import 'package:flutter/material.dart';
import '../widgets/item_deslizable_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> _elementos = [
    'Elemento 1',
    'Elemento 2',
    'Elemento 3',
    'Elemento 4',
    'Elemento 5',
  ];

  final Set<String> _elementosRojos = {};

  void _alternarColor(String elemento) {
    setState(() {
      if (_elementosRojos.contains(elemento)) {
        _elementosRojos.remove(elemento);
      } else {
        _elementosRojos.add(elemento);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Elementos'),
      ),
      body: ListView.builder(
        itemCount: _elementos.length,
        itemBuilder: (context, index) {
          final elemento = _elementos[index];
          return ItemDeslizableTile(
            titulo: elemento,
            estaMarcado: _elementosRojos.contains(elemento),
            onToggleColor: () => _alternarColor(elemento),
          );
        },
      ),
    );
  }
}
