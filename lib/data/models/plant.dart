import 'package:freezed_annotation/freezed_annotation.dart';

part 'plant.freezed.dart';

/// Immutable plant description assembled from the lookup sources
/// (GBIF names, Wikipedia photo/description, Permapeople sun/water).
///
/// Raw enum strings (watering, sunlight, …) are kept as-is; the UI maps them to
/// localized labels via `CareLabels`. The care-guide / cycle / toxicity fields
/// are unused with the current free sources but kept for forward compatibility.
@freezed
abstract class Plant with _$Plant {
  const Plant._();

  const factory Plant({
    required int id,
    required String commonName,
    required String scientificName,
    @Default(<String>[]) List<String> otherNames,
    String? imageUrl,
    String? description,
    String? watering,
    @Default(<String>[]) List<String> sunlight,
    String? careLevel,
    String? cycle,
    @Default(false) bool poisonousToPets,
    @Default(<String, String>{}) Map<String, String> careSections,
  }) = _Plant;
}
