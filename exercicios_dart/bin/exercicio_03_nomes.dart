// Exercício 3 - Processando uma lista de nomes

List<String> formatarNomes(List<String> nomes) {
  final formatados = <String>[];

  for (final nome in nomes) {
    // evita erro com string vazia no substring
    if (nome.isEmpty) continue;

    final primeiraLetra = nome[0].toUpperCase();
    final resto = nome.substring(1).toLowerCase();
    formatados.add('$primeiraLetra$resto');
  }

  return formatados;
}

void main() {
  final nomes = ['ana', 'Bia', 'CARLOS', 'daniel', 'eDUARDA'];

  print('Antes:  $nomes');
  print('Depois: ${formatarNomes(nomes)}');
}
