import 'package:dio/dio.dart';
import 'package:plant/core/care/pet_toxicity.dart';
import 'package:plant/data/gbif_api.dart';
import 'package:plant/data/models/plant.dart';
import 'package:plant/data/wikipedia_api.dart';

enum PlantApiError { notFound, network, unknown }

class PlantApiException implements Exception {
  const PlantApiException(this.kind, [this.query]);
  final PlantApiError kind;
  final String? query;

  @override
  String toString() => 'PlantApiException($kind, $query)';
}

/// Plant lookup orchestrator. No API key required.
///
/// - [WikipediaApi] resolves the (possibly misspelled) query to a canonical
///   title and supplies the photo, localized description, care guide and
///   toxicity.
/// - [GbifApi] supplies the canonical scientific name, a stable id, and the
///   localized common name.
class PlantApi {
  PlantApi({GbifApi? gbif, WikipediaApi? wikipedia})
      : _gbif = gbif ?? GbifApi(),
        _wikipedia = wikipedia ?? WikipediaApi();

  final GbifApi _gbif;
  final WikipediaApi _wikipedia;

  /// [lang] is the UI language code (en/nl) for the description + common name.
  Future<Plant> lookupByName(String name, {String lang = 'en'}) async {
    final query = name.trim();
    if (query.isEmpty) throw PlantApiException(PlantApiError.notFound, query);

    try {
      // 1. Typo-tolerant resolution → canonical title (usually scientific).
      final resolved = await _wikipedia.resolveTitle(query) ?? query;

      // 2. Probe the resolved page; it may be a disambiguation (e.g. "snake
      //    plant" → "Snakeplant"), in which case it's not the actual species.
      final probe = await _wikipedia.summary(resolved, lang: lang);

      // 3. Taxonomy. For disambiguation pages, identify from the original query
      //    (GBIF vernacular search) — searching the disambiguation title yields
      //    junk. Otherwise trust the resolved title, with a query fallback.
      var taxon = await _gbif.resolve(probe.isDisambiguation ? query : resolved);
      if (taxon.id == null && !probe.isDisambiguation) {
        final alt = await _gbif.resolve(query);
        if (alt.id != null) taxon = alt;
      }

      // A confirmed plant taxon (GBIF, kingdom Plantae) is required. No plant
      // match → it's not a plant ("asdf", "bmw m3", animals…) → not found.
      final taxonId = taxon.id;
      if (taxonId == null) {
        throw PlantApiException(PlantApiError.notFound, query);
      }

      final scientificName = taxon.scientificName ?? resolved;
      // Describe the plant from its scientific-name article when we have one,
      // else from the resolved title (only safe when it wasn't a disambiguation).
      final pageTitle = taxon.scientificName ??
          (probe.isDisambiguation ? null : resolved);

      // 4. Enrichment runs concurrently. Reuse the probe when it already
      //    describes the right page.
      final results = await Future.wait<dynamic>([
        (pageTitle == null || pageTitle == resolved)
            ? Future.value(probe)
            : _wikipedia.summary(pageTitle, lang: lang), //       0 photo + desc
        pageTitle == null
            ? Future.value((care: null, toxicity: null))
            : _wikipedia.careGuide(pageTitle, lang: lang), //     1 care + toxicity
        _gbif.vernacularNames(taxonId, lang), //                  2 common names
      ]);

      final wiki = results[0]
          as ({String? imageUrl, String? description, bool isDisambiguation});
      final guide = results[1] as ({String? care, String? toxicity});
      final commonNames = results[2] as List<String>;

      final common = _pickCommonName(commonNames, wiki.description);

      return Plant(
        id: taxonId,
        commonName: common ?? (probe.isDisambiguation ? scientificName : resolved),
        scientificName: scientificName,
        imageUrl: wiki.imageUrl,
        description: wiki.description,
        poisonousToPets:
            classifyPetToxicity(guide.toxicity) == PetToxicity.toxic,
        careSections: {
          if (guide.care != null) 'care': guide.care!,
          if (guide.toxicity != null) 'toxicity': guide.toxicity!,
        },
      );
    } on PlantApiException {
      rethrow;
    } on DioException {
      // A connectivity error bubbled up from a source → it's a network issue,
      // not a genuine "not found".
      throw PlantApiException(PlantApiError.network, query);
    } catch (_) {
      throw PlantApiException(PlantApiError.unknown, query);
    }
  }

  /// Picks the best common name: prefer one the Wikipedia lead actually uses
  /// (its first sentence lists the well-known names), else the top candidate.
  static String? _pickCommonName(List<String> candidates, String? description) {
    if (candidates.isEmpty) return null;
    if (description != null) {
      final lead = description.toLowerCase();
      for (final c in candidates) {
        if (lead.contains(c.toLowerCase())) return c;
      }
    }
    return candidates.first;
  }
}
