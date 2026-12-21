
import 'package:flutter_test/flutter_test.dart';
import 'package:weekwise/model/entities/course.dart';
import 'package:weekwise/model/entities/assessment.dart';
import 'package:weekwise/model/entities/academic_event.dart';

void main() {
  group('Course Entity Tests', () {
    test('copyWith updates course name and keeps other values', () {
      const course = Course(
        id: 1,
        name: 'Networks',
        code: 'CS401',
        finalWeight: 60,
      );

      final updated = course.copyWith(name: 'Operating Systems');

      expect(updated.name, 'Operating Systems');
      expect(updated.id, 1);
      expect(updated.code, 'CS401');
      expect(updated.finalWeight, 60);
    });
  });

  group('Assessment Entity Tests', () {
    test('copyWith updates obtained grade', () {
      const assessment = Assessment(
        id: 1,
        courseId: 10,
        type: AssessmentType.midterm,
        title: 'Midterm',
        totalGrade: 20,
      );

      final updated = assessment.copyWith(obtainedGrade: 18);

      expect(updated.obtainedGrade, 18);
      expect(updated.id, 1);
      expect(updated.courseId, 10);
      expect(updated.totalGrade, 20);
    });
  });

  group('AcademicEvent Entity Tests', () {
    test('copyWith updates event status', () {
      final event = AcademicEvent(
        id: 1,
        title: 'Database Quiz',
        type: EventType.quiz,
        dateTime: DateTime(2026, 12, 22),
      );

      final updated = event.copyWith(status: EventStatus.completed);

      expect(updated.status, EventStatus.completed);
      expect(updated.title, 'Database Quiz');
      expect(updated.id, 1);
      expect(updated.type, EventType.quiz);
    });
  });
}
