
import 'package:flutter_test/flutter_test.dart';
import 'package:weekwise/model/database/app_database.dart';
import 'package:weekwise/model/entities/assessment.dart';
import 'package:weekwise/model/entities/course.dart';
import 'package:weekwise/model/repo/assessment_repository.dart';
import 'package:weekwise/model/repo/course_repository.dart';

void main() {
  late AppDatabase database;
  late AssessmentRepository repository;
  late CourseRepository courses;
  late int courseId;

  setUp(() async {
    database = AppDatabase();
    repository = AssessmentRepository(database);
    courses = CourseRepository(database);
    courseId = await courses.addCourse(const Course(name: 'Networks'));
  });

  tearDown(() => database.close());

  Assessment midterm({int? course}) {
    return Assessment(
      courseId: course ?? courseId,
      type: AssessmentType.midterm,
      title: 'Midterm',
      totalGrade: 20,
    );
  }

  test('saves and retrieves an ungraded assessment', () async {
    final id = await repository.addAssessment(midterm());

    final saved = (await repository.getAssessmentById(id))!;

    expect(saved.type, AssessmentType.midterm);
    expect(saved.totalGrade, 20);
    expect(saved.obtainedGrade, isNull);
  });

  test('filters assessments by course', () async {
    final other = await courses.addCourse(const Course(name: 'Other'));
    await repository.addAssessment(midterm());
    await repository.addAssessment(midterm(course: other));

    final result = await repository.getAssessmentsByCourse(courseId);

    expect(result, hasLength(1));
    expect(result.single.courseId, courseId);
  });

  test('records the obtained grade', () async {
    final id = await repository.addAssessment(midterm());
    final saved = (await repository.getAssessmentById(id))!;

    await repository.updateAssessment(saved.copyWith(obtainedGrade: 17.5));

    expect((await repository.getAssessmentById(id))!.obtainedGrade, 17.5);
  });

  test('deletes an assessment', () async {
    final id = await repository.addAssessment(midterm());

    expect(await repository.deleteAssessment(id), 1);
    expect(await repository.getAssessmentById(id), isNull);
  });

  test('rejects an assessment for a missing course', () async {
    await expectLater(
      repository.addAssessment(midterm(course: 999)),
      throwsA(anything),
    );
  });

  test('deleting a course deletes its assessments', () async {
    await repository.addAssessment(midterm());

    await courses.deleteCourse(courseId);

    expect(await repository.getAllAssessments(), isEmpty);
  });

  test('returns all assessments', () async {
    await repository.addAssessment(midterm());
    await repository.addAssessment(
      Assessment(
        courseId: courseId,
        type: AssessmentType.quiz,
        title: 'Quiz 1',
        totalGrade: 10,
      ),
    );

    final result = await repository.getAllAssessments();

    expect(result, hasLength(2));
  });

  test('returns null when assessment does not exist', () async {
    final result = await repository.getAssessmentById(999);

    expect(result, isNull);
  });

  test('does not update an assessment without an id', () async {
    final result = await repository.updateAssessment(midterm());

    expect(result, isFalse);
  });

  test('returns zero when deleting a non-existing assessment', () async {
    final result = await repository.deleteAssessment(999);

    expect(result, 0);
  });
}
