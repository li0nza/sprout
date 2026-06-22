import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant/data/garden_store.dart';
import 'package:plant/data/models/plant.dart';
import 'package:plant/data/models/saved_plant.dart';

part 'detail_cubit.freezed.dart';

@freezed
abstract class DetailState with _$DetailState {
  const DetailState._();

  const factory DetailState({
    required Plant plant,
    SavedPlant? saved,
  }) = _DetailState;

  bool get isSaved => saved != null;
}

/// Drives the plant detail screen: showing info and editing the care log.
/// Created per-plant (the [Plant] comes from a scan or a saved entry).
class DetailCubit extends Cubit<DetailState> {
  DetailCubit(this._store, {required Plant plant})
      : super(DetailState(plant: plant, saved: _store.byId(plant.id)));

  final GardenStore _store;

  Future<void> addToGarden() async {
    final saved = await _store.save(state.plant);
    emit(state.copyWith(saved: saved));
  }

  /// Ensures the plant exists in the box (checks live state, not the possibly
  /// stale cubit state — e.g. it was deleted from the garden meanwhile).
  Future<void> _ensureSaved() async {
    if (!_store.contains(state.plant.id)) await _store.save(state.plant);
  }

  Future<void> markWatered(DateTime date) async {
    await _ensureSaved();
    await _store.setWatered(state.plant.id, date);
    emit(state.copyWith(saved: _store.byId(state.plant.id)));
  }

  Future<void> markFertilized(DateTime date) async {
    await _ensureSaved();
    await _store.setFertilized(state.plant.id, date);
    emit(state.copyWith(saved: _store.byId(state.plant.id)));
  }

  Future<void> setWateringInterval(int days) async {
    await _ensureSaved();
    await _store.setWateringInterval(state.plant.id, days);
    emit(state.copyWith(saved: _store.byId(state.plant.id)));
  }

  Future<void> setFertilizingInterval(int days) async {
    await _ensureSaved();
    await _store.setFertilizingInterval(state.plant.id, days);
    emit(state.copyWith(saved: _store.byId(state.plant.id)));
  }
}
