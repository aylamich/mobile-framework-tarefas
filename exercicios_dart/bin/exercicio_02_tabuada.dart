// Exercício 2 - Tabuada com loop

void exibirTabuada(int numero) {
  print('Tabuada do $numero');
  print('-' * 14);

  for (var i = 1; i <= 10; i++) {
    print('$numero x $i = ${numero * i}');
  }
}

void main() {
  exibirTabuada(7);
}
