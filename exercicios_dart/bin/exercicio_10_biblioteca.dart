// Exercício 10 - Mini-sistema de biblioteca

class Livro {
  String titulo;
  bool emprestado;

  Livro(this.titulo) : emprestado = false;
}

class Biblioteca {
  List<Livro> acervo = [];

  void adicionarLivro(Livro livro) {
    acervo.add(livro);
  }

  void emprestarLivro(String tituloDoLivro) {
    Livro? encontrado;

    // compara sem diferenciar maiúsculas/minúsculas
    for (final livro in acervo) {
      if (livro.titulo.toLowerCase() == tituloDoLivro.toLowerCase()) {
        encontrado = livro;
        break;
      }
    }

    if (encontrado == null) {
      throw Exception('O livro "$tituloDoLivro" não existe no acervo.');
    }

    if (encontrado.emprestado) {
      throw Exception('O livro "${encontrado.titulo}" já está emprestado.');
    }

    encontrado.emprestado = true;
    print('Empréstimo de "${encontrado.titulo}" registrado!');
  }

  void exibirAcervo() {
    print('\n=== Acervo ===');
    for (final livro in acervo) {
      final status = livro.emprestado ? 'Emprestado' : 'Disponível';
      print('- ${livro.titulo.padRight(28)} $status');
    }
    print('');
  }
}

void tentarEmprestar(Biblioteca biblioteca, String titulo) {
  try {
    biblioteca.emprestarLivro(titulo);
  } on Exception catch (e) {
    print('Erro: ${e.toString().replaceFirst('Exception: ', '')}');
  }
}

void main() {
  final biblioteca = Biblioteca();

  biblioteca.adicionarLivro(Livro('Dom Casmurro'));
  biblioteca.adicionarLivro(Livro('O Pequeno Príncipe'));
  biblioteca.adicionarLivro(Livro('Clean Code'));

  biblioteca.exibirAcervo();

  tentarEmprestar(biblioteca, 'Dom Casmurro'); // ok
  tentarEmprestar(biblioteca, 'dom casmurro'); // já emprestado
  tentarEmprestar(biblioteca, 'Harry Potter'); // não existe
  tentarEmprestar(biblioteca, 'Clean Code'); // ok

  biblioteca.exibirAcervo();
}
