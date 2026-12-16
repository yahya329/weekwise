import 'models.dart';

class ReminderService {
  /// Calculates reminder times based on the event type.
  static List<DateTime> calculateReminders(AcademicEvent event) {
    List<DateTime> reminders = [];
    final baseTime = event.type == EventType.assignment || event.type == EventType.project
        ? event.deadline
        : event.startTime;

    if (baseTime == null) return reminders;

    switch (event.type) {
      case EventType.quiz:
      case EventType.exam:
        // 1 day before + event time
        reminders.add(baseTime.subtract(const Duration(days: 1)));
        break;
      case EventType.assignment:
      case EventType.project:
        // 3 days before + 1 day before + deadline
        reminders.add(baseTime.subtract(const Duration(days: 3)));
        reminders.add(baseTime.subtract(const Duration(days: 1)));
        reminders.add(baseTime); // Deadline time
        break;
      case EventType.lecture:
        // 15 minutes before
        reminders.add(baseTime.subtract(const Duration(minutes: 15)));
        break;
    }

    // Filter out any reminders that are already in the past
    final now = DateTime.now();
    return reminders.where((time) => time.isAfter(now)).toList();
  }
}