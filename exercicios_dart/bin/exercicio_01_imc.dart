// Exercício 1 - Calculadora de IMC

double calcularIMC(double peso, double altura) {
  return peso / (altura * altura);
}

String interpretarIMC(double imc) {
  if (imc < 18.5) {
    return 'Abaixo do peso';
  } else if (imc < 25) {
    return 'Peso normal';
  } else if (imc < 30) {
    return 'Sobrepeso';
  } else {
    return 'Obesidade';
  }
}

void main() {
  // (nome, peso em kg, altura em metros)
  final pessoas = [
    ('Ana', 52.0, 1.70),
    ('Bruno', 72.5, 1.78),
    ('Carla', 80.0, 1.65),
    ('Diego', 110.0, 1.80),
  ];

  for (final (nome, peso, altura) in pessoas) {
    final imc = calcularIMC(peso, altura);
    print('$nome: IMC ${imc.toStringAsFixed(1)} -> ${interpretarIMC(imc)}');
  }
}
