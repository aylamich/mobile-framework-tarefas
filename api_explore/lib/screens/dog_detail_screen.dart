import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/dog_image.dart';

/// Visualização em tela cheia de uma imagem da galeria, com zoom
/// (InteractiveViewer) e a transição Hero vinda do card da grade.
class DogDetailScreen extends StatelessWidget {
  const DogDetailScreen({
    super.key,
    required this.dog,
    required this.heroTag,
  });

  final DogImage dog;
  final Object heroTag;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: Text(dog.breed),
      ),
      body: Center(
        child: Hero(
          tag: heroTag,
          child: InteractiveViewer(
            minScale: 0.8,
            maxScale: 4,
            child: CachedNetworkImage(
              imageUrl: dog.url,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
