import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Grade de placeholders animados exibida enquanto as imagens de
/// cães ainda estão carregando — bem mais agradável pra esse tipo
/// de conteúdo visual do que um único spinner central na tela toda.
class DogGridShimmer extends StatelessWidget {
  const DogGridShimmer({super.key, this.itemCount = 10});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: itemCount,
        itemBuilder: (context, index) => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
