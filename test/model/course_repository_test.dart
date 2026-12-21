
import 'package:flutter_test/flutter_test.dart';
import 'package:weekwise/model/database/app_database.dart';
import 'package:weekwise/model/entities/course.dart';
import 'package:weekwise/model/repo/course_repository.dart';

void main() {
  late AppDatabase database;
  late CourseRepository repository;

  setUp(() {
    database = AppDatabase();
    repository = CourseRepository(database);
  });

  tearDown(() => database.close());

  test('adds a course and reads it back', () async {
    final id = await repository.addCourse(
      const Course(name: 'Embedded Systems', code: 'CS401', finalWeight: 60),
    );

    final course = await repository.getCourseById(id);

    expect(course, isNotNull);
    expect(course!.name, 'Embedded Systems');
    expect(course.code, 'CS401');
    expect(course.finalWeight, 60);
    expect(course.quizWeight, isNull);
  });

  test('returns all courses', () async {
    await repository.addCourse(const Course(name: 'A'));
    await repository.addCourse(const Course(name: 'B'));

    final courses = await repository.getAllCourses();

    expect(courses.map((c) => c.name), unorderedEquals(['A', 'B']));
  });

  test('updates a course', () async {
    final id = await repository.addCourse(const Course(name: 'Old'));

    final updated = await repository.updateCourse(
      Course(id: id, name: 'New'),
    );

    expect(updated, isTrue);
    expect((await repository.getCourseById(id))!.name, 'New');
  });

  test('does not update a course without an id', () async {
    expect(
      await repository.updateCourse(const Course(name: 'X')),
      isFalse,
    );
  });

  test('deletes a course', () async {
    final id = await repository.addCourse(const Course(name: 'A'));

    expect(await repository.deleteCourse(id), 1);
    expect(await repository.getCourseById(id), isNull);
  });

  test('returns null when course does not exist', () async {
    final course = await repository.getCourseById(999);

    expect(course, isNull);
  });

  test('returns zero when deleting a non-existing course', () async {
    final deletedRows = await repository.deleteCourse(999);

    expect(deletedRows, 0);
  });
}
