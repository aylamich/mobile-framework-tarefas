import 'package:flutter/material.dart';

// A função main() é o ponto de entrada de todo app Flutter.
void main() {
  // runApp() "infla" o widget principal e o exibe na tela.
  runApp(const ProfileApp());
}

// Nosso widget principal. Agora é Stateful porque guarda o nome digitado pelo usuário.
class ProfileApp extends StatefulWidget {
  const ProfileApp({super.key});

  @override
  State<ProfileApp> createState() => _ProfileAppState();
}

class _ProfileAppState extends State<ProfileApp> {
  // Variável de estado: guarda o nome que está sendo exibido no cartão.
  String _displayedName = 'Nome do Usuário';

  // Controller que conecta o TextField ao nosso código Dart.
  final TextEditingController _nameController = TextEditingController();

  // Função chamada quando o botão é pressionado.
  void _updateName() {
    // setState() diz ao Flutter: "O estado mudou, por favor, reconstrua a UI!"
    setState(() {
      _displayedName = _nameController.text;
    });
  }

  @override
  void dispose() {
    // Boa prática: libera o controller da memória quando o widget é destruído.
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // MaterialApp é o widget que nos dá a base de um app (temas, navegação, etc.).
    return MaterialApp(
      // Scaffold é o "esqueleto" de uma tela: AppBar (barra superior) e body (corpo).
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Cartão de Perfil Interativo'),
          backgroundColor: Colors.blueGrey,
        ),
        body: Container(
          // Espaçamento interno de 16 pixels em todos os lados.
          padding: const EdgeInsets.all(16.0),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Usa a variável de estado, então muda quando o botão é clicado.
              Text(
                _displayedName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Desenvolvedor(a) Flutter em treinamento',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              // Campo de entrada de texto conectado ao controller.
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Digite seu nome',
                ),
              ),
              const SizedBox(height: 20),
              // Botão que aciona a atualização do nome exibido.
              ElevatedButton(
                onPressed: _updateName,
                child: const Text('Atualizar Nome'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
