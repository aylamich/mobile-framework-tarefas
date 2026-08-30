import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../exceptions/api_exception.dart';
import '../models/dog_image.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_shimmer.dart';
import 'dog_detail_screen.dart';

/// Galeria de cães aleatórios — o desafio final do tutorial.
///
/// Busca 10 imagens da Dog CEO API, exibe numa grade e permite
/// carregar um novo lote a qualquer momento pelo FloatingActionButton
/// "Carregar mais", exatamente como pedido no exercício.
class DogGalleryScreen extends StatefulWidget {
  const DogGalleryScreen({super.key});

  @override
  State<DogGalleryScreen> createState() => _DogGalleryScreenState();
}

class _DogGalleryScreenState extends State<DogGalleryScreen> {
  final _apiService = ApiService();
  late Future<List<DogImage>> _futureDogs;
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _futureDogs = _apiService.fetchDogImages();
  }

  Future<void> _loadMoreDogs() async {
    setState(() => _isLoadingMore = true);

    final future = _apiService.fetchDogImages();
    setState(() => _futureDogs = future);

    try {
      await future;
    } catch (_) {
      // O erro é exibido pelo próprio FutureBuilder abaixo.
    } finally {
      if (mounted) setState(() => _isLoadingMore = false);
    }
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<DogImage>>(
        future: _futureDogs,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const DogGridShimmer();
          }

          if (snapshot.hasError) {
            final message = snapshot.error is ApiException
                ? (snapshot.error as ApiException).message
                : 'Algo deu errado ao buscar os cães.';
            return ErrorView(message: message, onRetry: _loadMoreDogs);
          }

          final dogs = snapshot.data!;

          return RefreshIndicator(
            onRefresh: _loadMoreDogs,
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount: dogs.length,
              itemBuilder: (context, index) => _DogCard(dog: dogs[index]),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isLoadingMore ? null : _loadMoreDogs,
        icon: _isLoadingMore
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.pets),
        label: Text(_isLoadingMore ? 'Buscando...' : 'Carregar mais'),
      ),
    );
  }
}

/// Um card individual da grade: a foto do cão com um selinho
/// mostrando a raça por cima, e um toque abre a visualização cheia.
class _DogCard extends StatelessWidget {
  const _DogCard({required this.dog});

  final DogImage dog;

  @override
  Widget build(BuildContext context) {
    final heroTag = dog.url;

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => DogDetailScreen(dog: dog, heroTag: heroTag),
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: heroTag,
              child: CachedNetworkImage(
                imageUrl: dog.url,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(color: Colors.grey.shade200),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.broken_image_outlined),
                ),
              ),
            ),
            Positioned(
              left: 8,
              right: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  dog.breed,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
