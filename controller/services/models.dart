enum EventType { quiz, exam, assignment, project, lecture }
enum EventStatus { upcoming, completed, missed }

class AcademicEvent {
  final String id;
  final String title;
  final EventType type;
  final DateTime? startTime;
  final DateTime? endTime; // Used for fixed events like lectures/exams
  final DateTime? deadline; // Used for assignments/projects
  final String courseId;
  final EventStatus status;
  final String? gradeCategory; // e.g., "Midterm", "Final"
  final double? pointsAchieved; // Nullable: completed but not yet graded
  final double? maxPoints;

  AcademicEvent({
    required this.id,
    required this.title,
    required this.type,
    this.startTime,
    this.endTime,
    this.deadline,
    required this.courseId,
    this.status = EventStatus.upcoming,
    this.gradeCategory,
    this.pointsAchieved,
    this.maxPoints,
  });
}

class CourseGradeConfig {
  final String courseId;
  final Map<String, double> gradingDistribution; // e.g., {'Midterm': 15.0, 'Final': 50.0}

  CourseGradeConfig({required this.courseId, required this.gradingDistribution});
}