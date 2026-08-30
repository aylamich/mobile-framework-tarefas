import 'package:flutter/material.dart';

import '../exceptions/api_exception.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';

/// Tela que busca e exibe um post da JSONPlaceholder API.
///
/// É a versão "caprichada" do exemplo do tutorial: o mesmo conceito
/// de FutureBuilder + async/await, só que com um cartão bonito,
/// puxar-pra-atualizar e a possibilidade de sortear outro post.
class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final _apiService = ApiService();
  late Future<Post> _futurePost;

  @override
  void initState() {
    super.initState();
    _futurePost = _apiService.fetchPost(id: _randomPostId());
  }

  int _randomPostId() => 1 + (DateTime.now().millisecondsSinceEpoch % 100);

  Future<void> _loadNewPost() async {
    final future = _apiService.fetchPost(id: _randomPostId());
    setState(() => _futurePost = future);

    try {
      await future;
    } catch (_) {
      // O erro já é tratado visualmente pelo FutureBuilder abaixo.
    }
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _loadNewPost,
      child: FutureBuilder<Post>(
        future: _futurePost,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            final message = snapshot.error is ApiException
                ? (snapshot.error as ApiException).message
                : 'Algo deu errado ao buscar o post.';

            return ListView(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.7,
                  child: ErrorView(message: message, onRetry: _loadNewPost),
                ),
              ],
            );
          }

          final post = snapshot.data!;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.article_outlined, size: 18),
                        label: Text('Post #${post.id}'),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        post.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        post.body,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: OutlinedButton.icon(
                  onPressed: _loadNewPost,
                  icon: const Icon(Icons.shuffle),
                  label: const Text('Buscar outro post'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
