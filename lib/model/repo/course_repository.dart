
import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../entities/course.dart';

class CourseRepository {
  final AppDatabase database;

  CourseRepository(this.database);

  // Add a new course
  Future<int> addCourse(Course course) {
    return database.into(database.courses).insert(
      CoursesCompanion.insert(
        name: course.name,
        code: Value(course.code),
        assignmentWeight: Value(course.assignmentWeight),
        quizWeight: Value(course.quizWeight),
        midtermWeight: Value(course.midtermWeight),
        finalWeight: Value(course.finalWeight),
      ),
    );
  }

  // Get all courses
  Future<List<Course>> getAllCourses() async {
    final rows = await database.select(database.courses).get();

    return rows.map((row) {
      return Course(
        id: row.id,
        name: row.name,
        code: row.code,
        assignmentWeight: row.assignmentWeight,
        quizWeight: row.quizWeight,
        midtermWeight: row.midtermWeight,
        finalWeight: row.finalWeight,
      );
    }).toList();
  }

  // Get a course by ID
  Future<Course?> getCourseById(int id) async {
    final query = database.select(database.courses)
      ..where((course) => course.id.equals(id));

    final row = await query.getSingleOrNull();

    if (row == null) return null;

    return Course(
      id: row.id,
      name: row.name,
      code: row.code,
      assignmentWeight: row.assignmentWeight,
      quizWeight: row.quizWeight,
      midtermWeight: row.midtermWeight,
      finalWeight: row.finalWeight,
    );
  }

  // Update a course
  Future<bool> updateCourse(Course course) async {
    if (course.id == null) return false;

    final updatedRows = await (database.update(database.courses)
      ..where((row) => row.id.equals(course.id!)))
        .write(
      CoursesCompanion(
        name: Value(course.name),
        code: Value(course.code),
        assignmentWeight: Value(course.assignmentWeight),
        quizWeight: Value(course.quizWeight),
        midtermWeight: Value(course.midtermWeight),
        finalWeight: Value(course.finalWeight),
      ),
    );

    return updatedRows > 0;
  }

  // Delete a course
  Future<int> deleteCourse(int id) {
    return (database.delete(database.courses)
      ..where((course) => course.id.equals(id)))
        .go();
  }
}
