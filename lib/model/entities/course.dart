
class Course {
  final int? id;
  final String name;
  final String? code;

  // Grade distribution settings
  final double? assignmentWeight;
  final double? quizWeight;
  final double? midtermWeight;
  final double? finalWeight;

  const Course({
    this.id,
    required this.name,
    this.code,
    this.assignmentWeight,
    this.quizWeight,
    this.midtermWeight,
    this.finalWeight,
  });

  Course copyWith({
    int? id,
    String? name,
    String? code,
    double? assignmentWeight,
    double? quizWeight,
    double? midtermWeight,
    double? finalWeight,
  }) {
    return Course(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      assignmentWeight: assignmentWeight ?? this.assignmentWeight,
      quizWeight: quizWeight ?? this.quizWeight,
      midtermWeight: midtermWeight ?? this.midtermWeight,
      finalWeight: finalWeight ?? this.finalWeight,
    );
  }
}
