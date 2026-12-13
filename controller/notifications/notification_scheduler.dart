import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

// class mas2ool 3an el local notifications (schedule, update, cancel) men gheir net
// el mawa3eed bteegy ma7sooba gahza men member 3
class NotificationScheduler {
  NotificationScheduler._internal();
  static final NotificationScheduler instance = NotificationScheduler._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  // tazbeet el timezone w el plugin awel marra bas
  Future<void> initialize() async {
    if (_isInitialized) return;

    tz_data.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notificationsPlugin.initialize(initSettings);
    _isInitialized = true;
  }

  // benetlob el permission men el user (android 13+ w ios)
  Future<bool> requestPermissions() async {
    await initialize();

    // permission el android
    final androidImplementation =
        _notificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidImplementation != null) {
      final granted =
          await androidImplementation.requestNotificationsPermission();
      return granted ?? false;
    }

    // permission el ios
    final iosImplementation =
        _notificationsPlugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
    if (iosImplementation != null) {
      final granted = await iosImplementation.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return granted ?? false;
    }

    return true;
  }

  // ben3mel unique ID le kol reminder 3ashan mayedakhlosh fe ba3d
  int _buildNotificationId(String eventId, int reminderIndex) {
    return (eventId.hashCode.abs() % 100000) * 10 + reminderIndex;
  }

  // ben-schedule el reminders 3ala 7asab el list elly gaya men member 3
  Future<void> scheduleEventReminders({
    required String eventId,
    required String title,
    required String courseName,
    required List<DateTime> reminderTimes,
    int maxPreviousReminders = 5,
  }) async {
    await initialize();

    // nemsa7 el adeem el awel 3ashan law fe ta3deel mayeb2ash fe duplicate
    await cancelEventReminders(
      eventId: eventId,
      reminderCount: maxPreviousReminders,
    );

    final now = DateTime.now();

    const androidDetails = AndroidNotificationDetails(
      'weekwise_academic_channel',
      'Academic Reminders',
      channelDescription: 'Local notifications for lectures, quizzes, and deadlines',
      importance: Importance.high,
      priority: Priority.high,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(),
    );

    for (int i = 0; i < reminderTimes.length; i++) {
      final scheduledDate = reminderTimes[i];

      // law el wa2t da 3adda khalas faks
      if (scheduledDate.isBefore(now)) continue;

      final notificationId = _buildNotificationId(eventId, i);
      final tzScheduledTime = tz.TZDateTime.from(scheduledDate, tz.local);

      await _notificationsPlugin.zonedSchedule(
        notificationId,
        '$courseName: $title',
        'Upcoming academic event reminder',
        tzScheduledTime,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );

      debugPrint(
        '[NotificationScheduler] Scheduled ID=$notificationId for "$title" at $scheduledDate',
      );
    }
  }

  // law el user 3addel fel event ben3eed el schedule tany
  Future<void> rescheduleEventReminders({
    required String eventId,
    required String updatedTitle,
    required String courseName,
    required List<DateTime> updatedReminderTimes,
  }) async {
    await scheduleEventReminders(
      eventId: eventId,
      title: updatedTitle,
      courseName: courseName,
      reminderTimes: updatedReminderTimes,
    );
  }

  // benelghy kol el notifications beta3et el event law etmasa7 aw khelis
  Future<void> cancelEventReminders({
    required String eventId,
    int reminderCount = 5,
  }) async {
    await initialize();

    for (int i = 0; i < reminderCount; i++) {
      final notificationId = _buildNotificationId(eventId, i);
      await _notificationsPlugin.cancel(notificationId);
    }

    debugPrint('[NotificationScheduler] Cancelled reminders for eventId=$eventId');
  }
}