// Exercício 9 - Validação de saque com exceções
// Mesma ContaBancaria do exercício 4, mas agora o sacar lança exceção.

class ContaBancaria {
  String titular;
  double saldo;

  ContaBancaria(this.titular) : saldo = 0;

  void depositar(double valor) {
    saldo += valor;
  }

  void sacar(double valor) {
    if (valor > saldo) {
      throw Exception('Saldo insuficiente para este saque!');
    }

    saldo -= valor;
  }
}

// tira o "Exception: " que o Dart coloca na frente da mensagem
String mensagemAmigavel(Exception e) {
  return e.toString().replaceFirst('Exception: ', '');
}

void tentarSacar(ContaBancaria conta, double valor) {
  try {
    conta.sacar(valor);
    print('Saque de R\$ ${valor.toStringAsFixed(2)} realizado. '
        'Saldo atual: R\$ ${conta.saldo.toStringAsFixed(2)}');
  } on Exception catch (e) {
    print('Ops! Não foi possível sacar R\$ ${valor.toStringAsFixed(2)}: '
        '${mensagemAmigavel(e)}');
  }
}

void main() {
  final conta = ContaBancaria('Ayla');
  conta.depositar(300);

  tentarSacar(conta, 120); // válido
  tentarSacar(conta, 500); // inválido, cai no catch

  print('Saldo final: R\$ ${conta.saldo.toStringAsFixed(2)}');
}
