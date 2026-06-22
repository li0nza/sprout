import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// One grouped care reminder: all plants due for the same care type on the
/// same day are combined into a single notification.
class CareReminder {
  const CareReminder({
    required this.id,
    required this.isFertilizing,
    required this.when,
    required this.plantNames,
  });

  final int id;
  final bool isFertilizing;
  final DateTime when;
  final List<String> plantNames;
}

/// Localized notification copy, refreshed by the UI when the locale changes.
class NotificationCopy {
  const NotificationCopy({
    required this.waterTitle,
    required this.fertTitle,
    required this.waterBody,
    required this.fertBody,
  });

  final String waterTitle;
  final String fertTitle;
  final String Function(List<String> names) waterBody;
  final String Function(List<String> names) fertBody;

  static NotificationCopy fallback() => NotificationCopy(
        waterTitle: 'Time to water 🌿',
        fertTitle: 'Time to fertilize 🌱',
        waterBody: (n) => n.length == 1
            ? '${n.first} needs water today'
            : '${n.length} plants need water: ${n.join(', ')}',
        fertBody: (n) => n.length == 1
            ? '${n.first} needs fertilizing today'
            : '${n.length} plants need fertilizing: ${n.join(', ')}',
      );
}

/// Wraps `flutter_local_notifications` for watering/fertilizing reminders.
class NotificationService {
  NotificationService([FlutterLocalNotificationsPlugin? plugin])
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const _channelId = 'plant_care';
  static const _testId = 999000;

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      'Plant care reminders',
      channelDescription: 'Reminds you when a plant needs water or fertilizing',
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(
      presentAlert: true,
      presentBanner: true,
      presentSound: true,
    ),
  );

  final FlutterLocalNotificationsPlugin _plugin;
  bool _ready = false;
  NotificationCopy _copy = NotificationCopy.fallback();

  void setCopy(NotificationCopy copy) => _copy = copy;

  Future<void> init() async {
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      // keep default (UTC) if the platform timezone can't be resolved
    }

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwin = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: android,
        iOS: darwin,
        macOS: darwin,
      ),
    );
    _ready = true;
  }

  Future<void> requestPermissions() async {
    await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  /// Replaces all pending reminders with [reminders]. Past-due times are
  /// skipped (zonedSchedule cannot fire in the past).
  Future<void> scheduleCare(List<CareReminder> reminders) async {
    if (!_ready) return;
    await _plugin.cancelAll();
    final now = tz.TZDateTime.now(tz.local);
    for (final r in reminders) {
      final scheduled = tz.TZDateTime.from(r.when, tz.local);
      if (!scheduled.isAfter(now)) continue;
      await _plugin.zonedSchedule(
        id: r.id,
        title: r.isFertilizing ? _copy.fertTitle : _copy.waterTitle,
        body: r.isFertilizing
            ? _copy.fertBody(r.plantNames)
            : _copy.waterBody(r.plantNames),
        scheduledDate: scheduled,
        notificationDetails: _details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: '${r.id}',
      );
    }
  }

  /// Fires a one-off reminder ~5s from now (shows in foreground too).
  Future<void> showTest(String title, String body) async {
    if (!_ready) return;
    final when = tz.TZDateTime.now(tz.local).add(const Duration(seconds: 5));
    await _plugin.zonedSchedule(
      id: _testId,
      title: title,
      body: body,
      scheduledDate: when,
      notificationDetails: _details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  Future<void> cancelAll() => _plugin.cancelAll();
}
