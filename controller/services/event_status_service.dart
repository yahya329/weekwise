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

    if (event.type == EventType.lecture || event.type == EventType.exam || event.type == EventType.quiz) {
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
    } else if (event.type == EventType.assignment || event.type == EventType.project) {
      if (event.deadline == null) {
        errors.add('Deadline is required for assignments and projects.');
      }
    }

    return errors;
  }
}

// --- event_status_service.dart ---
import 'models.dart';

class EventStatusService {
  /// Provides clear rules for valid status changes.
  /// Handles automatic status updates based on time.
  static EventStatus determineStatus(AcademicEvent event) {
    if (event.status == EventStatus.completed) {
      return EventStatus.completed; // Once completed, stays completed
    }

    final targetTime = event.type == EventType.assignment || event.type == EventType.project
        ? event.deadline
        : event.endTime ?? event.startTime;

    if (targetTime != null && DateTime.now().isAfter(targetTime)) {
      // If time has passed and it's not completed, it's missed
      return EventStatus.missed;
    }

    return EventStatus.upcoming;
  }

  /// Validates if a manual status transition is allowed.
  static bool isValidTransition(EventStatus current, EventStatus next) {
    if (current == next) return true;
    
    // Rules: 
    // Upcoming -> Completed (Marked done)
    // Upcoming -> Missed (Auto or manual)
    // Missed -> Completed (User completed late)
    // Completed -> Upcoming (User un-checked it)
    if (current == EventStatus.completed && next == EventStatus.missed) {
      return false; // Cannot miss something already completed
    }
    return true;
  }
}