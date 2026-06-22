import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:plant/app.dart';
import 'package:plant/core/di/locator.dart';
import 'package:plant/data/garden_store.dart';
import 'package:plant/data/hive/hive_registrar.g.dart';
import 'package:plant/data/models/saved_plant.dart';
import 'package:plant/data/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapters();

  final notifications = NotificationService();
  await notifications.init();
  await notifications.requestPermissions();

  final gardenBox = await Hive.openBox<SavedPlant>(GardenStore.boxName);
  final settingsBox = await Hive.openBox<dynamic>('settings');

  setupLocator(
    gardenBox: gardenBox,
    settingsBox: settingsBox,
    notifications: notifications,
  );

  // Re-arm care reminders for already-saved plants.
  await getIt<GardenStore>().rebuildReminders();

  runApp(const PlantApp());
}
