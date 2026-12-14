
enum AssessmentType {
  assignment,
  quiz,
  midterm,
  finalExam,
  project,
  other,
}

class Assessment {
  final int? id;
  final int courseId;
  final AssessmentType type;
  final String title;
  final double totalGrade;
  final double? obtainedGrade;
  final DateTime? assessmentDate;

  const Assessment({
    this.id,
    required this.courseId,
    required this.type,
    required this.title,
    required this.totalGrade,
    this.obtainedGrade,
    this.assessmentDate,
  });

  Assessment copyWith({
    int? id,
    int? courseId,
    AssessmentType? type,
    String? title,
    double? totalGrade,
    double? obtainedGrade,
    DateTime? assessmentDate,
  }) {
    return Assessment(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      type: type ?? this.type,
      title: title ?? this.title,
      totalGrade: totalGrade ?? this.totalGrade,
      obtainedGrade: obtainedGrade ?? this.obtainedGrade,
      assessmentDate: assessmentDate ?? this.assessmentDate,
    );
  }
}
