/// Representa uma imagem de cachorro vinda da Dog CEO API.
///
/// A API só devolve uma lista de URLs, algo como:
/// https://images.dog.ceo/breeds/hound-afghan/n02088094_1003.jpg
///
/// A raca do cao vai embutida na propria URL (o segmento logo apos
/// "breeds/"), entao extraimos e formatamos esse nome aqui pra
/// conseguir mostrar algo bonito na tela, tipo "Afghan Hound", em
/// vez da URL crua.
class DogImage {
  final String url;
  final String breed;

  DogImage._({required this.url, required this.breed});

  factory DogImage.fromUrl(String url) {
    return DogImage._(url: url, breed: _extractBreedName(url));
  }

  static String _extractBreedName(String url) {
    try {
      final segments = Uri.parse(url).pathSegments;
      final breedIndex = segments.indexOf('breeds') + 1;

      if (breedIndex <= 0 || breedIndex >= segments.length) {
        return 'Cão misterioso';
      }

      final rawBreed = segments[breedIndex]; // ex: "hound-afghan"
      final parts = rawBreed.split('-');

      // A Dog CEO API guarda sub-raça e raça juntas e na ordem
      // invertida do que soa natural em inglês (ex: "hound-afghan"
      // quer dizer "Afghan Hound"), então quando houver duas partes
      // a gente inverte antes de exibir.
      final ordered = parts.length > 1 ? [parts[1], parts[0]] : parts;

      return ordered.map(_capitalize).join(' ');
    } catch (_) {
      return 'Cão misterioso';
    }
  }

  static String _capitalize(String word) =>
      word.isEmpty ? word : '${word[0].toUpperCase()}${word.substring(1)}';
}
