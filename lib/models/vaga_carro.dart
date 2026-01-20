class VagaCarro {
  String id;
  String placa;
  String modelo;
  String cor;
  int numeroVaga;        // numérico
  bool ocupada;          // booleano

  VagaCarro({
    required this.id,
    required this.placa,
    required this.modelo,
    required this.cor,
    required this.numeroVaga,
    required this.ocupada,
  });
}
