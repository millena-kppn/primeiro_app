import 'package:flutter/material.dart';
import '../models/vaga_carro.dart';
import 'dart:math';

class VagaFormPage extends StatefulWidget {
  final VagaCarro? vaga;
  const VagaFormPage({super.key, this.vaga});

  @override
  State<VagaFormPage> createState() => _VagaFormPageState();
}

class _VagaFormPageState extends State<VagaFormPage> {
  final placaCtrl = TextEditingController();
  final modeloCtrl = TextEditingController();
  final corCtrl = TextEditingController();
  final numeroCtrl = TextEditingController();
  bool ocupada = false;

  @override
  void initState() {
    super.initState();
    if (widget.vaga != null) {
      placaCtrl.text = widget.vaga!.placa;
      modeloCtrl.text = widget.vaga!.modelo;
      corCtrl.text = widget.vaga!.cor;
      numeroCtrl.text = widget.vaga!.numeroVaga.toString();
      ocupada = widget.vaga!.ocupada;
    }
  }

  void salvar() {
    final vaga = VagaCarro(
      id: widget.vaga?.id ?? Random().nextInt(99999).toString(),
      placa: placaCtrl.text,
      modelo: modeloCtrl.text,
      cor: corCtrl.text,
      numeroVaga: int.parse(numeroCtrl.text),
      ocupada: ocupada,
    );

    Navigator.pop(context, vaga);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Vaga')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: placaCtrl, decoration: const InputDecoration(labelText: 'Placa')),
            TextField(controller: modeloCtrl, decoration: const InputDecoration(labelText: 'Modelo')),
            TextField(controller: corCtrl, decoration: const InputDecoration(labelText: 'Cor')),
            TextField(
              controller: numeroCtrl,
              decoration: const InputDecoration(labelText: 'Número da vaga'),
              keyboardType: TextInputType.number,
            ),
            CheckboxListTile(
              value: ocupada,
              onChanged: (v) => setState(() => ocupada = v!),
              title: const Text('Vaga ocupada'),
            ),
            ElevatedButton(
              onPressed: salvar,
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
