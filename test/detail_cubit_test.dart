import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:plant/data/garden_store.dart';
import 'package:plant/data/hive/hive_registrar.g.dart';
import 'package:plant/data/models/plant.dart';
import 'package:plant/data/models/saved_plant.dart';
import 'package:plant/data/notification_service.dart';
import 'package:plant/features/detail/cubit/detail_cubit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory dir;
  late Box<SavedPlant> box;
  late GardenStore store;

  const plant = Plant(
    id: 1,
    commonName: 'Boston Fern',
    scientificName: 'Nephrolepis exaltata',
    watering: 'Average',
  );

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('detail_test');
    Hive.init(dir.path);
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapters();
    box = await Hive.openBox<SavedPlant>(GardenStore.boxName);
    store = GardenStore(box, NotificationService());
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    dir.deleteSync(recursive: true);
  });

  test('starts unsaved for a new plant', () {
    final cubit = DetailCubit(store, plant: plant);
    expect(cubit.state.isSaved, isFalse);
  });

  test('addToGarden persists the plant', () async {
    final cubit = DetailCubit(store, plant: plant);
    await cubit.addToGarden();
    expect(cubit.state.isSaved, isTrue);
    expect(store.contains(1), isTrue);
  });

  test('markWatered auto-saves and records the date', () async {
    final cubit = DetailCubit(store, plant: plant);
    final date = DateTime(2026, 6, 13);
    await cubit.markWatered(date);

    expect(cubit.state.isSaved, isTrue);
    expect(cubit.state.saved?.lastWatered, date);
    expect(store.byId(1)?.lastWatered, date);
  });

  test('markFertilized records independently of watering', () async {
    final cubit = DetailCubit(store, plant: plant);
    final date = DateTime(2026, 5, 1);
    await cubit.markFertilized(date);

    expect(cubit.state.saved?.lastFertilized, date);
    expect(cubit.state.saved?.lastWatered, isNull);
  });
}
