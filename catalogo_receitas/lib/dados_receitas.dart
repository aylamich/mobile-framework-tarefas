import 'receita_model.dart';

// Dados fictícios para nosso catálogo
final List<Receita> DADOS_RECEITAS = [
  Receita(
    id: 'r1',
    titulo: 'Bolo de Chocolate',
    ingredientes: 'Farinha, ovos, chocolate, açúcar, manteiga, fermento.',
    modoDePreparo:
        'Misture os ingredientes secos, adicione os úmidos, bata bem e asse por 40 minutos a 180°C.',
    imageUrl: 'URL_DA_IMAGEM_BOLO',
  ),
  Receita(
    id: 'r2',
    titulo: 'Macarrão à Carbonara',
    ingredientes: 'Massa, ovos, bacon, queijo parmesão, pimenta-do-reino.',
    modoDePreparo:
        'Cozinhe a massa, frite o bacon, misture com ovos e queijo fora do fogo para não talhar.',
    imageUrl: 'URL_DA_IMAGEM_MACARRAO',
  ),
  Receita(
    id: 'r3',
    titulo: 'Salada Caesar',
    ingredientes: 'Alface, frango grelhado, croutons, queijo parmesão, molho caesar.',
    modoDePreparo:
        'Monte a alface picada, adicione o frango fatiado, croutons, queijo e regue com o molho.',
    imageUrl: 'URL_DA_IMAGEM_SALADA',
  ),
  Receita(
    id: 'r4',
    titulo: 'Brigadeiro',
    ingredientes: 'Leite condensado, chocolate em pó, manteiga, granulado.',
    modoDePreparo:
        'Cozinhe o leite condensado com chocolate e manteiga até desgrudar da panela, enrole em bolinhas e passe no granulado.',
    imageUrl: 'URL_DA_IMAGEM_BRIGADEIRO',
  ),
];
