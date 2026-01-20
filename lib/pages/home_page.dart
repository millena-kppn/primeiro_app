import 'package:flutter/material.dart';
import '../models/vaga_carro.dart';
import '../widgets/vaga_tile.dart';
import 'vaga_form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<VagaCarro> vagas = [];

  void adicionarOuEditar({VagaCarro? vaga}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VagaFormPage(vaga: vaga),
      ),
    );

    if (resultado != null) {
      setState(() {
        if (vaga == null) {
          vagas.add(resultado);
        } else {
          final index = vagas.indexWhere((v) => v.id == vaga.id);
          vagas[index] = resultado;
        }
      });
    }
  }

  void excluir(VagaCarro vaga) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Excluir vaga'),
        content: const Text('Deseja excluir esta vaga?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                vagas.remove(vaga);
              });
              Navigator.pop(context);
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vagas de Carro')),
      body: vagas.isEmpty
          ? const Center(child: Text('Nenhuma vaga cadastrada'))
          : ListView.builder(
              itemCount: vagas.length,
              itemBuilder: (_, i) => VagaTile(
                vaga: vagas[i],
                onEdit: () => adicionarOuEditar(vaga: vagas[i]),
                onDelete: () => excluir(vagas[i]),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => adicionarOuEditar(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
