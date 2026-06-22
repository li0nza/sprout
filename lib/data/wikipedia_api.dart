import 'package:dio/dio.dart';
import 'package:plant/core/net/dio_errors.dart';

/// Free, key-less enrichment source for a real photo and a localized
/// description. Perenual's free tier returns neither, so we fill those gaps
/// from Wikipedia's REST summary endpoint (EN + NL supported).
class WikipediaApi {
  WikipediaApi({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
                // Wikimedia asks REST API clients to identify themselves.
                headers: {
                  'User-Agent': 'Sprout/1.0 (sprouttheapp@gmail.com)',
                },
              ),
            );

  final Dio _dio;

  /// Typo-tolerant name resolution. Returns Wikipedia's best-matching article
  /// title for [query] (e.g. "Spathyphillum" → "Spathiphyllum"), or null.
  /// Uses English by default so the result is a name Perenual also understands.
  Future<String?> resolveTitle(String query, {String lang = 'en'}) async {
    try {
      final res = await _dio.get<List<dynamic>>(
        'https://$lang.wikipedia.org/w/api.php',
        queryParameters: {
          'action': 'opensearch',
          'search': query,
          'limit': 1,
          'namespace': 0,
          'format': 'json',
        },
      );
      final data = res.data;
      final titles = (data != null && data.length > 1) ? data[1] as List? : null;
      final title = (titles != null && titles.isNotEmpty)
          ? (titles.first as String?)?.trim()
          : null;
      return (title != null && title.isNotEmpty) ? title : null;
    } on DioException catch (e) {
      if (isConnectivityError(e)) rethrow;
      return null;
    }
  }

  /// Looks up [title] in the given [lang] Wikipedia; falls back to English
  /// when the localized page has no usable content. Flags disambiguation pages
  /// (e.g. "Snakeplant") so the caller can resolve the real species elsewhere.
  Future<({String? imageUrl, String? description, bool isDisambiguation})>
      summary(String title, {required String lang}) async {
    final result = await _fetch(title, lang);
    if (result.description != null ||
        result.imageUrl != null ||
        result.isDisambiguation) {
      return result;
    }
    if (lang != 'en') return _fetch(title, 'en');
    return result;
  }

  Future<({String? imageUrl, String? description, bool isDisambiguation})>
      _fetch(String title, String lang) async {
    try {
      final url = 'https://$lang.wikipedia.org/api/rest_v1/page/summary/'
          '${Uri.encodeComponent(title)}';
      final res = await _dio.get<Map<String, dynamic>>(url);
      final data = res.data ?? const {};

      final extract = (data['extract'] as String?)?.trim();

      // Disambiguation pages carry no real description/photo. Some are typed
      // "standard" but read "X may refer to: …", so check the text too.
      final isDisambiguation = data['type'] == 'disambiguation' ||
          (extract != null &&
              RegExp(r'\b(may|can) refer to\b', caseSensitive: false)
                  .hasMatch(extract));
      if (isDisambiguation) {
        return (imageUrl: null, description: null, isDisambiguation: true);
      }

      final image = (data['originalimage'] as Map<String, dynamic>?)?['source']
              as String? ??
          (data['thumbnail'] as Map<String, dynamic>?)?['source'] as String?;

      return (
        imageUrl: image,
        description: (extract != null && extract.isNotEmpty) ? extract : null,
        isDisambiguation: false,
      );
    } on DioException catch (e) {
      if (isConnectivityError(e)) rethrow;
      return (imageUrl: null, description: null, isDisambiguation: false);
    }
  }

  /// Best-effort care guide: the article's "Cultivation/Care" section and its
  /// "Toxicity" section, as cleaned prose. Swallows all errors (enrichment).
  Future<({String? care, String? toxicity})> careGuide(
    String title, {
    required String lang,
  }) async {
    var result = await _careForLang(title, lang);
    if (result.care == null && result.toxicity == null && lang != 'en') {
      result = await _careForLang(title, 'en');
    }
    return result;
  }

  Future<({String? care, String? toxicity})> _careForLang(
    String title,
    String lang,
  ) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        'https://$lang.wikipedia.org/w/api.php',
        queryParameters: {
          'action': 'parse',
          'page': title,
          'prop': 'sections',
          'format': 'json',
          'redirects': 1,
        },
      );
      final sections =
          (res.data?['parse'] as Map<String, dynamic>?)?['sections']
                  as List<dynamic>? ??
              const [];

      String? indexFor(RegExp re) {
        for (final s in sections) {
          final line = (s as Map<String, dynamic>)['line'] as String? ?? '';
          if (re.hasMatch(line)) return s['index'] as String?;
        }
        return null;
      }

      // Match section headings in EN and NL (e.g. NL "Gebruik en verzorging",
      // "Teelt") so a localized article isn't skipped → English fallback.
      final careIdx = indexFor(RegExp(
          r'verzorging|teelt|kweek|cultivation|care|growing|grow',
          caseSensitive: false));
      final toxIdx = indexFor(
          RegExp(r'giftig|toxiciteit|toxic|poison', caseSensitive: false));

      return (
        care: careIdx == null ? null : await _sectionText(title, careIdx, lang),
        toxicity:
            toxIdx == null ? null : await _sectionText(title, toxIdx, lang),
      );
    } on DioException {
      return (care: null, toxicity: null);
    }
  }

  Future<String?> _sectionText(String title, String index, String lang) async {
    final res = await _dio.get<Map<String, dynamic>>(
      'https://$lang.wikipedia.org/w/api.php',
      queryParameters: {
        'action': 'parse',
        'page': title,
        'prop': 'text',
        'section': index,
        'format': 'json',
        'redirects': 1,
      },
    );
    final html =
        ((res.data?['parse'] as Map<String, dynamic>?)?['text']
            as Map<String, dynamic>?)?['*'] as String?;
    if (html == null) return null;
    final cleaned = _clean(html);
    return cleaned.isEmpty ? null : cleaned;
  }

  /// Strips Wikipedia section HTML to readable prose.
  static String _clean(String input) {
    var s = input;
    for (final tag in ['figure', 'style', 'table', 'sup', 'ref']) {
      s = s.replaceAll(
        RegExp('<$tag[^>]*>.*?</$tag>', dotAll: true, caseSensitive: false),
        '',
      );
    }
    s = s.replaceAll(RegExp(r'<[^>]+>'), '');
    s = _unescape(s);
    s = s.replaceAll('[edit]', '').replaceAll(RegExp(r'\[\d+\]'), '');

    final lines = s
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty && !l.startsWith('^'))
        .toList();
    // Drop a leading heading line (short, no sentence punctuation).
    if (lines.isNotEmpty && lines.first.length < 60 && !lines.first.contains('.')) {
      lines.removeAt(0);
    }

    var out = lines.join('\n\n').trim();
    if (out.length > 1500) out = '${out.substring(0, 1500).trimRight()}…';
    return out;
  }

  static String _unescape(String input) {
    var s = input
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&');
    s = s.replaceAllMapped(
      RegExp(r'&#(\d+);'),
      (m) => String.fromCharCode(int.parse(m[1]!)),
    );
    s = s.replaceAllMapped(
      RegExp(r'&#x([0-9a-fA-F]+);'),
      (m) => String.fromCharCode(int.parse(m[1]!, radix: 16)),
    );
    return s;
  }
}
