import 'package:flutter_test/flutter_test.dart';
import 'models.dart';
import 'date_resolver.dart';
import 'reminder_service.dart';
import 'conflict_checker.dart';
import 'grade_calculator.dart';

void main() {
  group('DateResolver Tests', () {
    test('Should throw error for ambiguous or invalid dates', () {
      expect(() => DateResolver.resolveDateTime('Next Tuesday'),
          throwsFormatException);
      expect(() => DateResolver.resolveDateTime(null), throwsFormatException);
    });

    test('Should handle past dates based on flag', () {
      final pastDate =
          DateTime.now().subtract(const Duration(days: 2)).toIso8601String();
      expect(
          () => DateResolver.resolveDateTime(pastDate), throwsFormatException);
      expect(DateResolver.resolveDateTime(pastDate, allowPast: true),
          isA<DateTime>());
    });
  });

  group('ReminderService Tests', () {
    test('Assignment should have 3 reminders', () {
      final event = AcademicEvent(
        id: '1',
        title: 'HW1',
        type: EventType.assignment,
        courseId: 'C1',
        deadline: DateTime.now().add(const Duration(days: 5)),
      );
      final reminders = ReminderService.calculateReminders(event);
      expect(reminders.length, 3);
    });

    test('Lecture should have 1 reminder 15 mins before', () {
      final startTime = DateTime.now().add(const Duration(hours: 2));
      final event = AcademicEvent(
        id: '2',
        title: 'Math',
        type: EventType.lecture,
        courseId: 'C1',
        startTime: startTime,
        endTime: startTime.add(const Duration(hours: 1)),
      );
      final reminders = ReminderService.calculateReminders(event);
      expect(reminders.length, 1);
      expect(reminders.first.difference(startTime).inMinutes, -15);
    });
  });

  group('ConflictChecker Tests', () {
    test('Detects overlapping fixed events', () {
      final e1 = AcademicEvent(
          id: '1',
          title: 'A',
          type: EventType.exam,
          courseId: 'C1',
          startTime: DateTime(2024, 1, 1, 10),
          endTime: DateTime(2024, 1, 1, 12));
      final e2 = AcademicEvent(
          id: '2',
          title: 'B',
          type: EventType.lecture,
          courseId: 'C1',
          startTime: DateTime(2024, 1, 1, 11),
          endTime: DateTime(2024, 1, 1, 13));

      final conflicts = ConflictChecker.checkConflicts(e1, [e2]);
      expect(conflicts.isNotEmpty, true);
      expect(conflicts.first.contains('Conflict'), true);
    });
  });

  group('GradeCalculator Tests', () {
    test('Calculates progress correctly and ignores ungraded completed tasks',
        () {
      final config = CourseGradeConfig(
          courseId: 'C1',
          gradingDistribution: {'Final': 50.0, 'Midterm': 50.0});

      final events = [
        // Completed and graded
        AcademicEvent(
            id: '1',
            title: 'Mid',
            type: EventType.exam,
            courseId: 'C1',
            pointsAchieved: 40.0),
        // Completed but NOT graded yet (should add 0 to achieved)
        AcademicEvent(
            id: '2',
            title: 'HW',
            type: EventType.assignment,
            courseId: 'C1',
            status: EventStatus.completed),
      ];

      final result = GradeCalculator.calculateProgress(config, events);

      expect(result.totalPossiblePoints, 100.0);
      expect(result.achievedPoints, 40.0);
      expect(result.progressPercentage, 40.0);
    });
  });
}
