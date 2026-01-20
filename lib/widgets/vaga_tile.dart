import 'package:flutter/material.dart';
import '../models/vaga_carro.dart';

class VagaTile extends StatelessWidget {
  final VagaCarro vaga;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const VagaTile({
    super.key,
    required this.vaga,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text('${vaga.modelo} - ${vaga.placa}'),
        subtitle: Text(
          'Cor: ${vaga.cor} | Vaga: ${vaga.numeroVaga} | '
          '${vaga.ocupada ? "Ocupada" : "Livre"}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
            IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}
