import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dados_receitas.dart';
import 'favoritas_provider.dart';
import 'detalhes_receita_screen.dart';

class FavoritasScreen extends StatelessWidget {
  const FavoritasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ouve o provider: sempre que uma receita for favoritada/desfavoritada
    // em qualquer lugar do app, esta tela se reconstrói automaticamente.
    final favoritasProvider = context.watch<FavoritasProvider>();
    final idsFavoritos = favoritasProvider.idsReceitasFavoritas;

    // Filtra a lista original, mantendo apenas as receitas favoritadas
    final receitasFavoritas =
        DADOS_RECEITAS.where((receita) => idsFavoritos.contains(receita.id)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Favoritas'),
      ),
      body: receitasFavoritas.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  'Você ainda não tem receitas favoritas.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            )
          : ListView.builder(
              itemCount: receitasFavoritas.length,
              itemBuilder: (ctx, index) {
                final receita = receitasFavoritas[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(receita.id.toUpperCase()),
                    ),
                    title: Text(receita.titulo),
                    subtitle: const Text('Clique para ver detalhes'),
                    trailing: const Icon(Icons.favorite, color: Colors.red),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetalhesReceitaScreen(receita: receita),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
