import 'package:get_it/get_it.dart';
import 'package:hive_ce/hive.dart';
import 'package:plant/data/garden_store.dart';
import 'package:plant/data/models/saved_plant.dart';
import 'package:plant/data/notification_service.dart';
import 'package:plant/data/plant_api.dart';
import 'package:plant/features/garden/cubit/garden_cubit.dart';
import 'package:plant/features/scan/cubit/scan_cubit.dart';
import 'package:plant/features/settings/cubit/settings_cubit.dart';

final getIt = GetIt.instance;

/// Wires data sources and cubits. Called from `main` after Hive boxes open.
/// Cubits depend directly on [PlantApi] and [GardenStore] — no repositories.
void setupLocator({
  required Box<SavedPlant> gardenBox,
  required Box<dynamic> settingsBox,
  required NotificationService notifications,
}) {
  getIt
    ..registerSingleton<NotificationService>(notifications)
    ..registerSingleton<GardenStore>(GardenStore(gardenBox, notifications))
    ..registerLazySingleton<PlantApi>(PlantApi.new)
    ..registerLazySingleton<SettingsCubit>(() => SettingsCubit(settingsBox))
    ..registerFactory<GardenCubit>(() => GardenCubit(getIt()))
    ..registerFactory<ScanCubit>(() => ScanCubit(getIt(), getIt()));
}
