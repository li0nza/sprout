import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant/data/models/plant.dart';

part 'saved_plant.freezed.dart';

/// A plant the user has added to their garden, plus its local care log.
///
/// Stores a full snapshot of the [Plant] data so the detail view works
/// offline. Persisted with Hive (adapter generated via `hive_adapters.dart`).
@freezed
abstract class SavedPlant with _$SavedPlant {
  const SavedPlant._();

  const factory SavedPlant({
    required int id,
    required String commonName,
    required String scientificName,
    required DateTime addedAt,
    @Default(<String>[]) List<String> otherNames,
    String? imageUrl,
    String? description,
    String? watering,
    @Default(<String>[]) List<String> sunlight,
    String? careLevel,
    String? cycle,
    @Default(false) bool poisonousToPets,
    @Default(<String, String>{}) Map<String, String> careSections,
    @Default(7) int wateringIntervalDays,
    @Default(14) int fertilizingIntervalDays,
    DateTime? lastWatered,
    DateTime? lastFertilized,
  }) = _SavedPlant;

  factory SavedPlant.fromPlant(Plant p, {required DateTime addedAt}) =>
      SavedPlant(
        id: p.id,
        commonName: p.commonName,
        scientificName: p.scientificName,
        addedAt: addedAt,
        otherNames: p.otherNames,
        imageUrl: p.imageUrl,
        description: p.description,
        watering: p.watering,
        sunlight: p.sunlight,
        careLevel: p.careLevel,
        cycle: p.cycle,
        poisonousToPets: p.poisonousToPets,
        careSections: p.careSections,
      );

  Plant toPlant() => Plant(
        id: id,
        commonName: commonName,
        scientificName: scientificName,
        otherNames: otherNames,
        imageUrl: imageUrl,
        description: description,
        watering: watering,
        sunlight: sunlight,
        careLevel: careLevel,
        cycle: cycle,
        poisonousToPets: poisonousToPets,
        careSections: careSections,
      );
}
