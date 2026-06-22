import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce/hive.dart';
import 'package:plant/data/garden_store.dart';
import 'package:plant/data/models/saved_plant.dart';

/// Streams the user's saved plants. State is the list itself (newest first);
/// it stays in sync with the Hive box via its listenable.
class GardenCubit extends Cubit<List<SavedPlant>> {
  GardenCubit(this._store) : super(const []) {
    _listenable = _store.listenable();
    _listenable.addListener(_refresh);
    _refresh();
  }

  final GardenStore _store;
  late final ValueListenable<Box<SavedPlant>> _listenable;

  void _refresh() => emit(_store.all());

  Future<void> remove(int id) => _store.remove(id);

  @override
  Future<void> close() {
    _listenable.removeListener(_refresh);
    return super.close();
  }
}
