import 'package:flutter_test/flutter_test.dart';
import 'package:plant/core/care/watering_schedule.dart';

void main() {
  group('WateringSchedule.status', () {
    final now = DateTime(2026, 6, 13);

    test('unknown when never watered', () {
      expect(
        WateringSchedule.status(intervalDays: 7, last: null, now: now),
        WateringStatus.unknown,
      );
    });

    test('ok shortly after watering', () {
      expect(
        WateringSchedule.status(
          intervalDays: 7,
          last: now.subtract(const Duration(days: 1)),
          now: now,
        ),
        WateringStatus.ok,
      );
    });

    test('dueSoon within two days of the interval', () {
      expect(
        WateringSchedule.status(
          intervalDays: 7,
          last: now.subtract(const Duration(days: 6)),
          now: now,
        ),
        WateringStatus.dueSoon,
      );
    });

    test('overdue at or beyond the interval', () {
      expect(
        WateringSchedule.status(
          intervalDays: 7,
          last: now.subtract(const Duration(days: 8)),
          now: now,
        ),
        WateringStatus.overdue,
      );
    });

    test('respects a custom interval', () {
      expect(
        WateringSchedule.status(
          intervalDays: 14,
          last: now.subtract(const Duration(days: 8)),
          now: now,
        ),
        WateringStatus.ok,
      );
    });
  });
}
