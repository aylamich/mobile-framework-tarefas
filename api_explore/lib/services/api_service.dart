import 'dart:convert';
import 'package:http/http.dart' as http;

import '../exceptions/api_exception.dart';
import '../models/dog_image.dart';
import '../models/post_model.dart';

/// Centraliza toda a comunicação com APIs externas.
///
/// Manter essa lógica isolada da UI (em vez de espalhar chamadas
/// http.get pelas telas, como no passo a passo original) facilita
/// testar, reaproveitar e até trocar de biblioteca HTTP no futuro
/// sem precisar mexer em nada visual.
class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const _postsBaseUrl = 'https://jsonplaceholder.typicode.com';
  static const _dogsBaseUrl = 'https://dog.ceo/api';

  /// Busca um post específico pelo [id] (de 1 a 100 na JSONPlaceholder).
  Future<Post> fetchPost({int id = 1}) async {
    final url = Uri.parse('$_postsBaseUrl/posts/$id');

    try {
      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return Post.fromJson(json);
      }

      throw ApiException(
        'O servidor respondeu com status ${response.statusCode}.',
      );
    } on ApiException {
      rethrow;
    } catch (error) {
      throw ApiException(
        'Não foi possível carregar o post. Verifique sua conexão.',
        error,
      );
    }
  }

  /// Busca [count] URLs de imagens de cães aleatórios e já devolve
  /// tudo convertido em [DogImage], com a raça extraída da URL.
  Future<List<DogImage>> fetchDogImages({int count = 10}) async {
    final url = Uri.parse('$_dogsBaseUrl/breeds/image/random/$count');

    try {
      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;

        if (json['status'] != 'success') {
          throw const ApiException('A API retornou um status inesperado.');
        }

        final urls = (json['message'] as List<dynamic>).cast<String>();
        return urls.map(DogImage.fromUrl).toList();
      }

      throw ApiException(
        'O servidor respondeu com status ${response.statusCode}.',
      );
    } on ApiException {
      rethrow;
    } catch (error) {
      throw ApiException(
        'Não foi possível carregar as imagens de cães. Verifique sua conexão.',
        error,
      );
    }
  }

  void dispose() => _client.close();
}
