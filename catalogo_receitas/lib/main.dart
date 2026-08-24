import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'dados_receitas.dart';
import 'detalhes_receita_screen.dart';
import 'favoritas_provider.dart';
import 'favoritas_screen.dart';

void main() {
  runApp(
    // Envolvemos nosso app com o ChangeNotifierProvider
    ChangeNotifierProvider(
      create: (context) => FavoritasProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Receitas',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        useMaterial3: true,
      ),
      home: const ListaReceitasScreen(),
    );
  }
}

class ListaReceitasScreen extends StatelessWidget {
  const ListaReceitasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Receitas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Ver favoritas',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritasScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: DADOS_RECEITAS.length,
        itemBuilder: (ctx, index) {
          final receita = DADOS_RECEITAS[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: CircleAvatar(
                // backgroundImage: NetworkImage(receita.imageUrl), // Descomente se tiver URLs
                child: Text(receita.id.toUpperCase()),
              ),
              title: Text(receita.titulo),
              subtitle: const Text('Clique para ver detalhes'),
              trailing: Consumer<FavoritasProvider>(
                builder: (ctx, favoritasProvider, child) {
                  final isFav = favoritasProvider.isFavorita(receita.id);
                  return Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  );
                },
              ),
              onTap: () {
                // Ação de navegação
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
