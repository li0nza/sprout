import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant/data/garden_store.dart';
import 'package:plant/data/models/plant.dart';
import 'package:plant/data/plant_api.dart';

part 'scan_cubit.freezed.dart';

@freezed
sealed class ScanState with _$ScanState {
  const factory ScanState.initial() = ScanInitial;
  const factory ScanState.loading() = ScanLoading;
  const factory ScanState.loaded(Plant plant, {required bool alreadySaved}) =
      ScanLoaded;
  const factory ScanState.error(PlantApiError error, String query) = ScanError;
}

/// Resolves a scanned/typed plant name into a [Plant] via [PlantApi].
class ScanCubit extends Cubit<ScanState> {
  ScanCubit(this._api, this._store) : super(const ScanState.initial());

  final PlantApi _api;
  final GardenStore _store;

  String? _lastCode;
  DateTime? _lastAt;

  /// Called for each QR detection. Debounces duplicate reads of the same code.
  /// [lang] is the UI language code used for the Wikipedia description.
  void onDetect(String code, {required String lang}) {
    final now = DateTime.now();
    final isDuplicate = code == _lastCode &&
        _lastAt != null &&
        now.difference(_lastAt!) < const Duration(seconds: 2);
    // Ignore while a lookup is in-flight or a result is already shown.
    if (isDuplicate || state is ScanLoading || state is ScanLoaded) return;
    _lastCode = code;
    _lastAt = now;
    lookup(code, lang: lang);
  }

  Future<void> lookup(String name, {required String lang}) async {
    final query = name.trim();
    if (query.isEmpty || state is ScanLoading) return;
    emit(const ScanState.loading());
    try {
      final plant = await _api.lookupByName(query, lang: lang);
      emit(ScanState.loaded(plant, alreadySaved: _store.contains(plant.id)));
    } on PlantApiException catch (e) {
      emit(ScanState.error(e.kind, query));
    }
  }

  void reset() {
    _lastCode = null;
    _lastAt = null;
    emit(const ScanState.initial());
  }
}
