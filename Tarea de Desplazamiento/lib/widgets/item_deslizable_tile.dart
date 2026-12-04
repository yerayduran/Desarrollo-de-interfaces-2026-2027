import 'package:flutter/material.dart';

class ItemDeslizableTile extends StatelessWidget {
  final String titulo;
  final bool estaMarcado;
  final VoidCallback onToggleColor;

  const ItemDeslizableTile({
    super.key,
    required this.titulo,
    required this.estaMarcado,
    required this.onToggleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(titulo),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
      ),
      confirmDismiss: (_) async {
        onToggleColor();
        return false;
      },
      child: Container(
        color: estaMarcado ? Colors.red : Colors.white,
        child: ListTile(
          title: Text(titulo),
        ),
      ),
    );
  }
}
