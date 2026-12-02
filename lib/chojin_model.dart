import 'dart:convert';
import 'dart:io';

class Chojin {
  final String name;
  String? imageUrl;
  String? levelChojin; // la faction
  int rating = 10;

  Chojin(this.name);

  // Mapa: malId del personatge (MyAnimeList) -> faction
  static const Map<int, String> _factionsById = {
    3364: 'Chojin',               // Suguru
    25096: 'Chojin',              // Terryman
    41780: 'Chojin',              // Robin Mask
    29743: 'Chojin',              // Warsman
    8079: 'Chojin',               // Ramenman
    25095: 'Chojin',              // Brocken Jr.
    25071: 'Seven Devil',         // Buffaloman
    146059: 'Seven Devil',        // Springman
    146064: 'Seven Devil',        // Stecasseking
    146061: 'Seven Devil',        // The Mountain
    146060: 'Seven Devil',        // Atlantis
    141475: 'Seven Devil',        // Blackhole
    146063: 'Seven Devil',        // Mr Khamen
    33757: 'Six Devil Knights',   // Ashuraman
    25088: 'Six Devil Knights',   // Sunshine
    168152: 'Six Devil Knights',  // The Ninja
    168133: 'Six Devil Knights',  // Planetman
    168151: 'Six Devil Knights',  // Junkman
    191672: 'Six Devil Knights',  // Sneagator
    33788: 'Perfect',             // Neptuneman
    191815: 'Perfect',            // Big the budo
    191870: 'Perfect Origin',     // Justiceman
    191869: 'Perfect Origin',     // Silverman
    171575: 'Perfect Origin',     // Akuma Shogun
  };

  // Llista de factions sense repetits (la fa servir el filtre del main).
  // .toSet() elimina duplicats i .toList() ho torna a convertir en llista.
  static final List<String> factions = _factionsById.values.toSet().toList();

  // Cache: una sola petició HTTP compartida per tots els Chojin
  static Future<List>? _charactersCache;

  static Future<List> _loadCharacters() {
    return _charactersCache ??= _fetchCharacters().catchError((e) {
      _charactersCache = null; // si falla, es pot tornar a provar
      return <dynamic>[];
    });
  }

  static Future<List> _fetchCharacters() async {
    final http = HttpClient();
    try {
      final uri = Uri.https('jikan.lucashdo.com', '/v1/anime/3272/characters');
      final request = await http.getUrl(uri);
      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();
      final decoded = json.decode(body);
      return decoded is List ? decoded : (decoded['data'] ?? []);
    } finally {
      http.close();
    }
  }

  // Omple imageUrl i levelChojin buscant el personatge a l'API
  Future<void> getImageUrl() async {
    if (imageUrl != null) return;
    try {
      final search = name.toLowerCase();
      final data = await _loadCharacters();

      final match = data.firstWhere(
            (item) => item['name'].toString().toLowerCase().contains(search),
        orElse: () => null,
      );

      if (match != null) {
        imageUrl = match['imageUrl'];
        final malId = match['malId'] ?? 0;
        levelChojin = _factionsById[malId] ?? 'Chojin';
      }
    } catch (_) {
      // Si falla, simplement no hi haurà imatge
    }
  }
}