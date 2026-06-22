import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:plant/data/garden_store.dart';
import 'package:plant/data/hive/hive_registrar.g.dart';
import 'package:plant/data/models/plant.dart';
import 'package:plant/data/models/saved_plant.dart';
import 'package:plant/data/notification_service.dart';

class _FakeNotifications extends NotificationService {
  List<CareReminder> last = [];

  @override
  Future<void> scheduleCare(List<CareReminder> reminders) async {
    last = reminders;
  }
}

SavedPlant _plant(int id, String name, DateTime added) => SavedPlant(
      id: id,
      commonName: name,
      scientificName: 's$id',
      addedAt: added,
    );

void main() {
  group('GardenStore.nextReminderFor', () {
    test('one interval after last care, at 09:00', () {
      final due = GardenStore.nextReminderFor(
          DateTime(2026, 6, 13, 14), 7, DateTime(2026, 6, 14, 12));
      expect(due, DateTime(2026, 6, 20, 9));
    });

    test('overdue → next 09:00 reminder', () {
      final due = GardenStore.nextReminderFor(
          DateTime(2026, 6, 1), 7, DateTime(2026, 6, 14, 12));
      expect(due, DateTime(2026, 6, 15, 9));
    });
  });

  group('GardenStore.buildReminders grouping', () {
    test('plants due the same day + type are combined', () {
      final p1 = _plant(1, 'Aloe', DateTime(2026, 6, 1));
      final p2 = _plant(2, 'Fern', DateTime(2026, 6, 1));
      final reminders =
          GardenStore.buildReminders([p1, p2], DateTime(2026, 6, 5, 12));

      final water = reminders.where((r) => !r.isFertilizing).toList();
      final fert = reminders.where((r) => r.isFertilizing).toList();

      expect(water.length, 1, reason: 'both water reminders combine into one');
      expect(water.first.plantNames, containsAll(['Aloe', 'Fern']));
      expect(fert.length, 1);
      expect(fert.first.plantNames, containsAll(['Aloe', 'Fern']));
      // distinct ids per group
      expect(reminders.map((r) => r.id).toSet().length, reminders.length);
    });
  });

  group('GardenStore reminders', () {
    late Directory dir;
    late Box<SavedPlant> box;
    late _FakeNotifications notifications;
    late GardenStore store;

    setUp(() async {
      dir = Directory.systemTemp.createTempSync('notif_test');
      Hive.init(dir.path);
      if (!Hive.isAdapterRegistered(0)) Hive.registerAdapters();
      box = await Hive.openBox<SavedPlant>(GardenStore.boxName);
      notifications = _FakeNotifications();
      store = GardenStore(box, notifications);
    });

    tearDown(() async {
      await Hive.deleteFromDisk();
      dir.deleteSync(recursive: true);
    });

    test('saving a plant schedules a future watering reminder', () async {
      await store.save(
          const Plant(id: 7, commonName: 'Aloe', scientificName: 'Aloe vera'));
      final water = notifications.last.where((r) => !r.isFertilizing);
      expect(water, isNotEmpty);
      expect(water.first.plantNames, contains('Aloe'));
      expect(water.first.when.isAfter(DateTime.now()), isTrue);
    });

    test('removing the last plant clears reminders', () async {
      await store.save(
          const Plant(id: 7, commonName: 'Aloe', scientificName: 'Aloe vera'));
      await store.remove(7);
      expect(notifications.last, isEmpty);
    });
  });
}
