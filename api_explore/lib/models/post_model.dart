/// Representa um post retornado pela JSONPlaceholder API.
///
/// Encapsular a resposta em uma classe (em vez de usar direto um
/// `Map<String, dynamic>`) nos dá segurança de tipo, autocompletar
/// na IDE e evita que um erro de digitação numa chave do JSON só
/// seja descoberto em tempo de execução.
class Post {
  final int userId;
  final int id;
  final String title;
  final String body;

  const Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  /// Cria um [Post] a partir do Map já decodificado do JSON da API.
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  @override
  String toString() => 'Post(id: $id, title: $title)';
}
