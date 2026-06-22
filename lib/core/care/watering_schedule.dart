/// Derives watering due-status from a per-plant interval (days) and the
/// last-watered date.
enum WateringStatus { unknown, ok, dueSoon, overdue }

class WateringSchedule {
  const WateringSchedule._();

  static const int defaultIntervalDays = 7;

  static WateringStatus status({
    required int intervalDays,
    required DateTime? last,
    DateTime? now,
  }) {
    if (last == null) return WateringStatus.unknown;

    final reference = now ?? DateTime.now();
    final days = reference.difference(last).inDays;
    if (days >= intervalDays) return WateringStatus.overdue;
    if (days >= intervalDays - 2) return WateringStatus.dueSoon;
    return WateringStatus.ok;
  }

  static int daysSince(DateTime date, {DateTime? now}) =>
      (now ?? DateTime.now()).difference(date).inDays;
}
