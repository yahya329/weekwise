// --- event_validator.dart ---
import 'models.dart';
import 'date_resolver.dart';

class EventValidator {
  /// Validates event information before saving.
  /// Returns a list of error messages. Empty list means valid.
  static List<String> validateEvent(AcademicEvent event) {
    List<String> errors = [];

    if (event.title.trim().isEmpty) {
      errors.add('Event title cannot be empty.');
    }

    if (event.type == EventType.lecture ||
        event.type == EventType.exam ||
        event.type == EventType.quiz) {
      if (event.startTime == null) {
        errors.add('Start time is required for this event type.');
      }
      if (event.endTime != null && event.startTime != null) {
        try {
          DateResolver.validateFixedEventTime(event.startTime!, event.endTime!);
        } catch (e) {
          errors.add(e.toString());
        }
      }
    } else if (event.type == EventType.assignment ||
        event.type == EventType.project) {
      if (event.deadline == null) {
        errors.add('Deadline is required for assignments and projects.');
      }
    }

    return errors;
  }
}
