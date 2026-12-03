import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as zones;
import 'package:timezone/timezone.dart' as tz;

import 'reminder_schedule.dart';

/// A reminder with the words it shows.
typedef Notice = ({PlannedReminder plan, String title, String body});

/// What puts reminders on the device. Tests pass their own.
abstract class ReminderNotifier {
  bool get supported;

  /// Whether the person allows notifications, asking them if needed.
  Future<bool> askPermission();

  /// Drops every scheduled reminder and schedules these.
  Future<void> replace(List<Notice> notices);

  Future<void> cancelAll();
}

/// Notifications the phone raises by itself, with no server involved.
class PhoneNotifier implements ReminderNotifier {
  const PhoneNotifier();

  static final _plugin = FlutterLocalNotificationsPlugin();
  static Future<void>? _ready;
  static Future<void> _last = Future.value();

  /// One change at a time, so a quick second switch cannot mix schedules.
  static Future<void> _inTurn(Future<void> Function() change) {
    final next = _last.then((_) => change());
    _last = next.catchError((Object _) {});
    return next;
  }

  @override
  bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  static Future<void> _init() => _ready ??= () async {
    zones.initializeTimeZones();
    final zone = await FlutterTimezone.getLocalTimezone();
    final known = tz.timeZoneDatabase.locations.containsKey(zone.identifier);
    tz.setLocalLocation(
      tz.getLocation(known ? zone.identifier : 'Asia/Ho_Chi_Minh'),
    );
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_nori'),
        // Permission is asked when a reminder is switched on, not at start.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  }();

  @override
  Future<bool> askPermission() async {
    await _init();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    return await ios?.requestPermissions(alert: true, sound: true) ?? false;
  }

  @override
  Future<void> replace(List<Notice> notices) => _inTurn(() async {
    await _init();
    await _plugin.cancelAll();
    for (final (:plan, :title, :body) in notices) {
      final at = nextTime(tz.TZDateTime.now(tz.local), plan);
      await _plugin.zonedSchedule(
        id: plan.id,
        title: title,
        body: body,
        scheduledDate: tz.TZDateTime(
          tz.local,
          at.year,
          at.month,
          at.day,
          at.hour,
          at.minute,
        ),
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails('reminders', 'Nhắc nhở'),
          iOS: DarwinNotificationDetails(),
        ),
        // Within a few minutes is enough, and needs no alarm permission.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: plan.daysAway != null
            ? null
            : plan.weekday == null
            ? DateTimeComponents.time
            : DateTimeComponents.dayOfWeekAndTime,
      );
    }
  });

  @override
  Future<void> cancelAll() => _inTurn(() async {
    await _init();
    await _plugin.cancelAll();
  });
}
