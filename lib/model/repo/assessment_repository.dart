
import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../entities/assessment.dart';

class AssessmentRepository {
  final AppDatabase database;

  AssessmentRepository(this.database);

  // Add a new assessment
  Future<int> addAssessment(Assessment assessment) {
    return database.into(database.assessments).insert(
      AssessmentsCompanion.insert(
        courseId: assessment.courseId,
        type: assessment.type.name,
        title: assessment.title,
        totalGrade: assessment.totalGrade,
        obtainedGrade: Value(assessment.obtainedGrade),
        assessmentDate: Value(assessment.assessmentDate),
      ),
    );
  }

  // Get all assessments
  Future<List<Assessment>> getAllAssessments() async {
    final rows = await database.select(database.assessments).get();

    return rows.map(_mapToAssessment).toList();
  }

  // Get assessments by course
  Future<List<Assessment>> getAssessmentsByCourse(int courseId) async {
    final query = database.select(database.assessments)
      ..where((assessment) => assessment.courseId.equals(courseId));

    final rows = await query.get();

    return rows.map(_mapToAssessment).toList();
  }

  // Get assessment by ID
  Future<Assessment?> getAssessmentById(int id) async {
    final query = database.select(database.assessments)
      ..where((assessment) => assessment.id.equals(id));

    final row = await query.getSingleOrNull();

    return row == null ? null : _mapToAssessment(row);
  }

  // Update assessment
  Future<bool> updateAssessment(Assessment assessment) async {
    if (assessment.id == null) return false;

    final updatedRows = await (database.update(database.assessments)
      ..where((row) => row.id.equals(assessment.id!)))
        .write(
      AssessmentsCompanion(
        courseId: Value(assessment.courseId),
        type: Value(assessment.type.name),
        title: Value(assessment.title),
        totalGrade: Value(assessment.totalGrade),
        obtainedGrade: Value(assessment.obtainedGrade),
        assessmentDate: Value(assessment.assessmentDate),
      ),
    );

    return updatedRows > 0;
  }

  // Delete assessment
  Future<int> deleteAssessment(int id) {
    return (database.delete(database.assessments)
      ..where((assessment) => assessment.id.equals(id)))
        .go();
  }

  // Convert database row to Assessment
  Assessment _mapToAssessment(AssessmentData row) {
    return Assessment(
      id: row.id,
      courseId: row.courseId,
      type: AssessmentType.values.byName(row.type),
      title: row.title,
      totalGrade: row.totalGrade,
      obtainedGrade: row.obtainedGrade,
      assessmentDate: row.assessmentDate,
    );
  }
}
