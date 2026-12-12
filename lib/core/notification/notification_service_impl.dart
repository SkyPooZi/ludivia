import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import 'notification_service.dart';

class NotificationServiceImpl extends NotificationService {
  NotificationServiceImpl();

  static const int _reminderId = 1001;
  static const String _channelId = 'ludivia_backlog';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _ready = false;

  @override
  Future<void> init() async {
    if (_ready) return;
    try {
      tz_data.initializeTimeZones();
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info));
      const settings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      );
      await _plugin.initialize(settings);
      _ready = true;
    } catch (e) {
      debugPrint('NotificationService.init gagal: $e');
    }
  }

  @override
  Future<bool> requestPermission() async {
    await init(); // each repository creates its own instance, so init lazily
    if (!_ready) return false;
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final granted = await android?.requestNotificationsPermission();
    return granted ?? true;
  }

  @override
  Future<bool> scheduleWeeklyBacklogReminder({
    int weekday = DateTime.friday,
    int hour = 20,
    int minute = 0,
    String body =
        'Backlog-mu menunggu. Buka Ludivia dan pilih satu game malam ini.',
  }) async {
    await init();
    if (!_ready) return false;
    final granted = await requestPermission();
    if (!granted) return false;

    await _plugin.zonedSchedule(
      _reminderId,
      'Main apa malam ini?',
      body,
      _nextInstance(weekday, hour, minute),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          'Pengingat backlog',
          channelDescription:
              'Pengingat mingguan untuk memainkan game di backlog',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
    return true;
  }

  @override
  Future<void> cancelBacklogReminder() async {
    await init();
    if (!_ready) return;
    await _plugin.cancel(_reminderId);
  }

  tz.TZDateTime _nextInstance(int weekday, int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var date = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    while (date.weekday != weekday || !date.isAfter(now)) {
      date = date.add(const Duration(days: 1));
    }
    return date;
  }
}
