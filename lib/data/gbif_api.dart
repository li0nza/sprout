import 'package:dio/dio.dart';
import 'package:plant/core/net/dio_errors.dart';

/// Free, key-less taxonomy source (GBIF) for the canonical scientific name,
/// a stable taxon id, and localized common (vernacular) names.
class GbifApi {
  GbifApi({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://api.gbif.org/v1',
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
                headers: {'User-Agent': 'Sprout/1.0 (sprouttheapp@gmail.com)'},
              ),
            );

  final Dio _dio;

  /// GBIF backbone key for kingdom Plantae — used to confine results to plants
  /// (GBIF also covers animals, fungi, etc.; e.g. "iris" is also an insect).
  static const int _plantaeKey = 6;

  /// Resolves a name to a GBIF **plant** taxon: exact/fuzzy match first, then a
  /// full-text fallback (which also matches vernacular names).
  Future<({int? id, String? scientificName})> resolve(String name) async {
    try {
      final m = await _dio.get<Map<String, dynamic>>(
        '/species/match',
        queryParameters: {'name': name, 'kingdom': 'Plantae'},
      );
      // Accept only real taxon matches. HIGHERRANK means it only matched up to
      // a higher level (e.g. the kingdom itself → canonical "Plantae"), so skip.
      final type = m.data?['matchType'];
      final key = m.data?['usageKey'] as int?;
      final isPlant = m.data?['kingdomKey'] == _plantaeKey ||
          m.data?['kingdom'] == 'Plantae';
      if ((type == 'EXACT' || type == 'FUZZY') && key != null && isPlant) {
        return (id: key, scientificName: m.data?['canonicalName'] as String?);
      }
    } on DioException catch (e) {
      if (isConnectivityError(e)) rethrow;
      // otherwise fall through to search
    }

    try {
      final s = await _dio.get<Map<String, dynamic>>(
        '/species/search',
        queryParameters: {'q': name, 'limit': 1, 'highertaxonKey': _plantaeKey},
      );
      final results = s.data?['results'] as List<dynamic>? ?? const [];
      if (results.isNotEmpty) {
        final r = results.first as Map<String, dynamic>;
        return (
          id: (r['nubKey'] ?? r['key']) as int?,
          scientificName: r['canonicalName'] as String?,
        );
      }
    } on DioException catch (e) {
      if (isConnectivityError(e)) rethrow;
      // ignore non-connectivity errors
    }

    return (id: null, scientificName: null);
  }

  /// Candidate common names for [lang] (en/nl), tidied and de-duplicated,
  /// ordered best-first: `preferred` entries, then by how often GBIF lists them
  /// (frequency ≈ how well-known the name is). The caller can further prefer a
  /// name that the Wikipedia lead actually uses.
  Future<List<String>> vernacularNames(int id, String lang) async {
    final want = lang == 'nl' ? 'nld' : 'eng';
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        '/species/$id/vernacularNames',
        queryParameters: {'limit': 200},
      );
      final all = (res.data?['results'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>();

      var entries = all.where((e) => e['language'] == want).toList();
      if (entries.isEmpty && want != 'eng') {
        entries = all.where((e) => e['language'] == 'eng').toList();
      }

      final counts = <String, int>{};
      final preferred = <String>{};
      for (final e in entries) {
        final name = _tidy((e['vernacularName'] as String?) ?? '');
        if (name.isEmpty) continue;
        counts[name] = (counts[name] ?? 0) + 1;
        if (e['preferred'] == true) preferred.add(name);
      }

      final ordered = counts.keys.toList()
        ..sort((a, b) {
          final pa = preferred.contains(a) ? 1 : 0;
          final pb = preferred.contains(b) ? 1 : 0;
          if (pa != pb) return pb - pa;
          return counts[b]! - counts[a]!;
        });
      return ordered;
    } on DioException {
      return const [];
    }
  }

  static String _tidy(String raw) {
    // Some GBIF entries pack several names into one field ("Snake plant,
    // Mother-in-law's tongue, …") — keep just the first.
    final first = raw.split(RegExp(r'[;,]')).first;
    return first
        .replaceAll(RegExp(r'[_-]'), ' ')
        .trim()
        .split(RegExp(r'\s+'))
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }
}
