import 'models.dart';

class GradeResult {
  final double totalPossiblePoints;
  final double achievedPoints;
  final double progressPercentage;

  GradeResult(this.totalPossiblePoints, this.achievedPoints, this.progressPercentage);
}

class GradeCalculator {
  /// Calculates course grades and progress.
  static GradeResult calculateProgress(CourseGradeConfig config, List<AcademicEvent> courseEvents) {
    double totalPossible = 0.0;
    double achieved = 0.0;

    // 1. Calculate total possible points from the course syllabus (config)
    for (var points in config.gradingDistribution.values) {
      totalPossible += points;
    }

    // 2. Calculate achieved points from completed & graded events
    for (var event in courseEvents) {
      if (event.pointsAchieved != null) {
        achieved += event.pointsAchieved!;
      } 
      // Note: If an assignment is completed but pointsAchieved is null, 
      // we do not add points, nor do we penalize the student yet.
    }

    // 3. Calculate progress (Achieved / Total Possible)
    // Progress is 0 if totalPossible is 0
    double progress = totalPossible > 0 ? (achieved / totalPossible) * 100 : 0.0;

    return GradeResult(totalPossible, achieved, progress);
  }
}