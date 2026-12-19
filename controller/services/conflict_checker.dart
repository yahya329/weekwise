import 'models.dart';

class ConflictChecker {
  /// Checks a new event against a list of existing events.
  /// Returns a list of validation messages.
  static List<String> checkConflicts(AcademicEvent newEvent, List<AcademicEvent> existingEvents) {
    List<String> conflicts = [];

    for (var existing in existingEvents) {
      // 1. Duplicate Detection
      if (_isDuplicate(newEvent, existing)) {
        conflicts.add('Duplicate detected: An identical event "${existing.title}" already exists.');
        continue; 
      }

      // 2. Overlap Detection (Only for fixed events like Lectures, Exams, Quizzes)
      if (_isFixedEvent(newEvent) && _isFixedEvent(existing)) {
        if (_hasOverlap(newEvent, existing)) {
          conflicts.add('Conflict detected: Overlaps with "${existing.title}".');
        }
      }
    }

    return conflicts;
  }

  static bool _isFixedEvent(AcademicEvent event) {
    return event.type == EventType.lecture || event.type == EventType.exam || event.type == EventType.quiz;
  }

  static bool _isDuplicate(AcademicEvent a, AcademicEvent b) {
    return a.title.toLowerCase() == b.title.toLowerCase() &&
           a.type == b.type &&
           a.startTime == b.startTime &&
           a.deadline == b.deadline;
  }

  static bool _hasOverlap(AcademicEvent a, AcademicEvent b) {
    if (a.startTime == null || a.endTime == null || b.startTime == null || b.endTime == null) {
      return false;
    }
    // Overlap logic: A starts before B ends AND A ends after B starts
    return a.startTime!.isBefore(b.endTime!) && a.endTime!.isAfter(b.startTime!);
  }
}