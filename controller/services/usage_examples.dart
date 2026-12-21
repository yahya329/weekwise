import 'models.dart';
import 'date_resolver.dart';
import 'event_validator.dart';
import 'conflict_checker.dart';
import 'reminder_service.dart';
import 'event_status_service.dart';

void main() {
  showUsageExample();
}

void showUsageExample() {
  print('--- Weekwise Services Usage Example ---');

  try {
    // 1. AI provides a date string
    final aiDateString =
        DateTime.now().add(const Duration(days: 7)).toIso8601String();
    final resolvedDate = DateResolver.resolveDateTime(aiDateString);
    print('Resolved Date: $resolvedDate');

    // 2. Create a new Event
    final newExam = AcademicEvent(
      id: 'e101',
      title: 'Physics Final',
      type: EventType.exam,
      courseId: 'PHY101',
      startTime: resolvedDate,
      endTime: resolvedDate.add(const Duration(hours: 2)),
    );

    // 3. Validate Event
    final validationErrors = EventValidator.validateEvent(newExam);
    if (validationErrors.isNotEmpty) {
      print('Validation Errors: $validationErrors');
      return;
    }

    // 4. Check for conflicts (Assume we have an existing list of events)
    final existingEvents = <AcademicEvent>[]; // Empty for this example
    final conflicts = ConflictChecker.checkConflicts(newExam, existingEvents);
    if (conflicts.isNotEmpty) {
      print('Conflicts found: $conflicts');
    } else {
      print('No conflicts detected. Event is safe to save.');
    }

    // 5. Calculate Reminders
    final reminders = ReminderService.calculateReminders(newExam);
    print('Scheduled Reminders for App:');
    for (var r in reminders) {
      print(' - ${r.toString()}');
    }

    // 6. Check current status
    final currentStatus = EventStatusService.determineStatus(newExam);
    print('Current Status: ${currentStatus.name}');
  } catch (e) {
    print('Error: $e');
  }
}
