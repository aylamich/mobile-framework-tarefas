// Exercício 8 - Simulação de busca de dados (async)

Future<String> buscarNomeDeUsuario(int id) async {
  // finge que está esperando a resposta de um servidor
  await Future.delayed(const Duration(seconds: 2));
  return 'Usuário com ID $id: Ana';
}

Future<void> main() async {
  print('Buscando usuário...');

  final usuario = await buscarNomeDeUsuario(42);

  print('Encontrado! $usuario');
}
