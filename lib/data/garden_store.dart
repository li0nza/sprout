import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:plant/data/models/plant.dart';
import 'package:plant/data/models/saved_plant.dart';
import 'package:plant/data/notification_service.dart';

/// Local persistence for the user's garden, backed by a Hive box keyed by the
/// plant's taxon id. Cubits talk to this directly (no repository layer).
///
/// After any change that affects the care schedule it rebuilds all reminders,
/// combining plants due for the same care type on the same day into one
/// notification (via [NotificationService]).
class GardenStore {
  GardenStore(this._box, this._notifications);

  static const String boxName = 'garden';
  static const _reminderHour = 9; // local time of day for reminders

  final Box<SavedPlant> _box;
  final NotificationService _notifications;

  /// All saved plants, newest first.
  List<SavedPlant> all() {
    final list = _box.values.toList()
      ..sort((a, b) => b.addedAt.compareTo(a.addedAt));
    return list;
  }

  SavedPlant? byId(int id) => _box.get(id);

  bool contains(int id) => _box.containsKey(id);

  /// Reactive handle for `ValueListenableBuilder` driven UIs.
  ValueListenable<Box<SavedPlant>> listenable() => _box.listenable();

  Future<SavedPlant> save(Plant plant, {DateTime? at}) async {
    final saved = SavedPlant.fromPlant(plant, addedAt: at ?? DateTime.now());
    await _box.put(saved.id, saved);
    await rebuildReminders();
    return saved;
  }

  Future<void> setWatered(int id, DateTime date) async {
    final current = _box.get(id);
    if (current == null) return;
    await _box.put(id, current.copyWith(lastWatered: date));
    await rebuildReminders();
  }

  Future<void> setFertilized(int id, DateTime date) async {
    final current = _box.get(id);
    if (current == null) return;
    await _box.put(id, current.copyWith(lastFertilized: date));
    await rebuildReminders();
  }

  Future<void> setWateringInterval(int id, int days) async {
    final current = _box.get(id);
    if (current == null) return;
    await _box.put(id, current.copyWith(wateringIntervalDays: days));
    await rebuildReminders();
  }

  Future<void> setFertilizingInterval(int id, int days) async {
    final current = _box.get(id);
    if (current == null) return;
    await _box.put(id, current.copyWith(fertilizingIntervalDays: days));
    await rebuildReminders();
  }

  Future<void> remove(int id) async {
    await _box.delete(id);
    await rebuildReminders();
  }

  /// Recomputes and reschedules every reminder (call at startup too).
  Future<void> rebuildReminders() {
    return _notifications.scheduleCare(buildReminders(_box.values, DateTime.now()));
  }

  /// Groups plants by (care type, due day) into combined reminders.
  static List<CareReminder> buildReminders(
    Iterable<SavedPlant> plants,
    DateTime now,
  ) {
    final groups = <String, ({bool fert, DateTime when, List<String> names})>{};

    void add(SavedPlant p, {required bool fert, required DateTime when}) {
      final key = '${fert ? 'f' : 'w'}-${when.year}-${when.month}-${when.day}';
      final group = groups.putIfAbsent(
        key,
        () => (fert: fert, when: when, names: <String>[]),
      );
      group.names.add(p.commonName);
    }

    for (final p in plants) {
      add(p,
          fert: false,
          when: nextReminderFor(
              p.lastWatered ?? p.addedAt, p.wateringIntervalDays, now));
      add(p,
          fert: true,
          when: nextReminderFor(
              p.lastFertilized ?? p.addedAt, p.fertilizingIntervalDays, now));
    }

    var id = 1;
    return [
      for (final g in groups.values)
        CareReminder(
          id: id++,
          isFertilizing: g.fert,
          when: g.when,
          plantNames: g.names,
        ),
    ];
  }

  /// Watering reminder time for a plant (kept for convenience/tests).
  static DateTime nextReminder(SavedPlant plant, {DateTime? now}) =>
      nextReminderFor(
        plant.lastWatered ?? plant.addedAt,
        plant.wateringIntervalDays,
        now ?? DateTime.now(),
      );

  /// [reminderHour] local, one interval after [last]; if past, the next
  /// upcoming reminder hour.
  static DateTime nextReminderFor(DateTime last, int intervalDays, DateTime now) {
    var due = DateTime(last.year, last.month, last.day, _reminderHour)
        .add(Duration(days: intervalDays));
    if (due.isBefore(now)) {
      final todayAt = DateTime(now.year, now.month, now.day, _reminderHour);
      due = now.isBefore(todayAt) ? todayAt : todayAt.add(const Duration(days: 1));
    }
    return due;
  }
}
