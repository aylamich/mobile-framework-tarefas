// Exercício 7 - Personagens de um jogo com habilidades

abstract class Personagem {
  String nome;

  Personagem(this.nome);

  void atacar();
}

mixin PodeCorrer {
  void correr() {
    print('Correndo rapidamente!');
  }
}

mixin PodeLancarMagia {
  void lancarMagia(String magia) {
    print('Lançando a magia: $magia!');
  }
}

class Guerreiro extends Personagem with PodeCorrer {
  Guerreiro(super.nome);

  @override
  void atacar() {
    print('Atacando com a espada!');
  }
}

class Mago extends Personagem with PodeCorrer, PodeLancarMagia {
  Mago(super.nome);

  @override
  void atacar() {
    print('Atacando com o cajado!');
  }
}

void main() {
  final guerreiro = Guerreiro('Conan');
  final mago = Mago('Gandalf');

  print('--- ${guerreiro.nome} (Guerreiro) ---');
  guerreiro.atacar();
  guerreiro.correr();

  print('\n--- ${mago.nome} (Mago) ---');
  mago.atacar();
  mago.correr();
  mago.lancarMagia('Bola de Fogo');
}
