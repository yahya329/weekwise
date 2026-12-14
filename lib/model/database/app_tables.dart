
part of 'app_database.dart';

@DataClassName('CourseData')
class Courses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get code => text().nullable()();
  RealColumn get assignmentWeight => real().nullable()();
  RealColumn get quizWeight => real().nullable()();
  RealColumn get midtermWeight => real().nullable()();
  RealColumn get finalWeight => real().nullable()();
}

@DataClassName('AcademicEventData')
class AcademicEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get courseId => integer().nullable()();
  TextColumn get type => text()();
  DateTimeColumn get eventDateTime => dateTime()();
  TextColumn get description => text().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('pending'))();

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (course_id) REFERENCES courses (id) ON DELETE SET NULL',
  ];
}

@DataClassName('AssessmentData')
class Assessments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer()();
  TextColumn get type => text()();
  TextColumn get title => text()();
  RealColumn get totalGrade => real()();
  RealColumn get obtainedGrade => real().nullable()();
  DateTimeColumn get assessmentDate => dateTime().nullable()();

  @override
  List<String> get customConstraints => [
    'FOREIGN KEY (course_id) REFERENCES courses (id) ON DELETE CASCADE',
  ];
}
