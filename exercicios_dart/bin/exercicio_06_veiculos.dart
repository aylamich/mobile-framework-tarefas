// Exercício 6 - Hierarquia de veículos

class Veiculo {
  String marca;

  Veiculo(this.marca);

  void acelerar() {
    print('O veículo está acelerando!');
  }
}

class Carro extends Veiculo {
  int numeroDePortas;

  Carro(super.marca, this.numeroDePortas);

  @override
  void acelerar() {
    print('O carro está acelerando! Vrum vrum!');
  }
}

class Moto extends Veiculo {
  Moto(super.marca);

  @override
  void acelerar() {
    print('A moto está acelerando! Randandan!');
  }
}

void main() {
  final carro = Carro('Fiat', 4);
  final moto = Moto('Honda');

  print('${carro.marca} (${carro.numeroDePortas} portas):');
  carro.acelerar();

  print('\n${moto.marca}:');
  moto.acelerar();
}
