import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Calculadora Simples'),
          backgroundColor: Colors.blueGrey,
        ),
        body: const CalculatorScreen(),
      ),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // Um controller para cada campo de número.
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();

  // Variável de estado que guarda o resultado da operação.
  double _resultado = 0.0;
  String _mensagemErro = '';

  // Lê e converte os dois números digitados.
  // Retorna null (e mostra uma mensagem de erro) se algum campo for inválido.
  List<double>? _lerNumeros() {
    final num1 = double.tryParse(_controller1.text.replaceAll(',', '.'));
    final num2 = double.tryParse(_controller2.text.replaceAll(',', '.'));

    if (num1 == null || num2 == null) {
      setState(() {
        _mensagemErro = 'Digite dois números válidos.';
      });
      return null;
    }

    setState(() {
      _mensagemErro = '';
    });
    return [num1, num2];
  }

  void _somar() {
    final numeros = _lerNumeros();
    if (numeros == null) return;
    setState(() {
      _resultado = numeros[0] + numeros[1];
    });
  }

  void _subtrair() {
    final numeros = _lerNumeros();
    if (numeros == null) return;
    setState(() {
      _resultado = numeros[0] - numeros[1];
    });
  }

  void _multiplicar() {
    final numeros = _lerNumeros();
    if (numeros == null) return;
    setState(() {
      _resultado = numeros[0] * numeros[1];
    });
  }

  void _dividir() {
    final numeros = _lerNumeros();
    if (numeros == null) return;

    if (numeros[1] == 0) {
      setState(() {
        _mensagemErro = 'Não é possível dividir por zero.';
      });
      return;
    }

    setState(() {
      _resultado = numeros[0] / numeros[1];
    });
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: _controller1,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true, signed: true),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Número 1',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller2,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true, signed: true),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Número 2',
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: _somar, child: const Text('+')),
              ElevatedButton(onPressed: _subtrair, child: const Text('-')),
              ElevatedButton(onPressed: _multiplicar, child: const Text('*')),
              ElevatedButton(onPressed: _dividir, child: const Text('/')),
            ],
          ),
          const SizedBox(height: 30),
          if (_mensagemErro.isNotEmpty)
            Text(
              _mensagemErro,
              style: const TextStyle(color: Colors.red, fontSize: 14),
            ),
          Text(
            'Resultado: ${_resultado.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
