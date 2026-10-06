// Exercício 5 - Sistema de cadastro de produtos

// mantive os nomes em maiúsculo como pede o enunciado
// ignore_for_file: constant_identifier_names
enum StatusProduto { DISPONIVEL, ESGOTADO }

class Produto {
  String nome;
  double preco;
  StatusProduto status;

  Produto(this.nome, this.preco, this.status);

  void exibirInfo() {
    final situacao =
        status == StatusProduto.DISPONIVEL ? 'Disponível' : 'Esgotado';

    print(
        '${nome.padRight(20)} R\$ ${preco.toStringAsFixed(2).padLeft(8)}   [$situacao]');
  }
}

void main() {
  final produtos = <Produto>[
    Produto('Teclado mecânico', 349.90, StatusProduto.DISPONIVEL),
    Produto('Mouse sem fio', 89.90, StatusProduto.ESGOTADO),
    Produto('Monitor 24"', 899.00, StatusProduto.DISPONIVEL),
  ];

  print('=== Produtos cadastrados ===');
  for (final produto in produtos) {
    produto.exibirInfo();
  }
}
