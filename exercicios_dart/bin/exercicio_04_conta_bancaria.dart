// Exercício 4 - Modelando uma conta bancária

class ContaBancaria {
  String titular;
  double saldo;

  ContaBancaria(this.titular) : saldo = 0;

  void depositar(double valor) {
    saldo += valor;
  }

  bool sacar(double valor) {
    if (valor > saldo) return false;

    saldo -= valor;
    return true;
  }
}

void main() {
  final conta = ContaBancaria('Ayla');

  conta.depositar(500);
  conta.depositar(250.75);
  print('Saldo após depósitos: R\$ ${conta.saldo.toStringAsFixed(2)}');

  for (final valor in [200.0, 1000.0, 50.0]) {
    final deuCerto = conta.sacar(valor);
    final resultado = deuCerto ? 'ok' : 'saldo insuficiente';
    print('Saque de R\$ ${valor.toStringAsFixed(2)}: $resultado');
  }

  print(
      'Saldo final de ${conta.titular}: R\$ ${conta.saldo.toStringAsFixed(2)}');
}
