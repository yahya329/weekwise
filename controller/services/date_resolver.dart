import 'models.dart';

class DateResolver {
  /// Validates and resolves date/time provided by the AI or UI.
  /// Throws [FormatException] for invalid or ambiguous data.
  static DateTime resolveDateTime(String? dateString, {bool allowPast = false}) {
    if (dateString == null || dateString.trim().isEmpty) {
      throw const FormatException('Date and time cannot be empty.');
    }

    // Try parsing standard ISO 8601 format
    DateTime? parsedDate = DateTime.tryParse(dateString);

    if (parsedDate == null) {
      // If standard parsing fails, we DO NOT guess. We throw an error.
      throw const FormatException(
          'Ambiguous or invalid date format. Please provide a clear date (e.g., YYYY-MM-DD HH:MM).');
    }

    if (!allowPast && parsedDate.isBefore(DateTime.now())) {
      throw const FormatException('Event date cannot be in the past.');
    }

    return parsedDate;
  }

  /// Validates that a fixed event has a logical start and end time.
  static void validateFixedEventTime(DateTime start, DateTime end) {
    if (end.isBefore(start) || end.isAtSameMomentAs(start)) {
      throw const FormatException('End time must be after start time.');
    }
  }
}