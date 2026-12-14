import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'app_tables.dart';
part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Courses,
    AcademicEvents,
    Assessments,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(
          NativeDatabase.memory(
            setup: (database) {
              database.execute('PRAGMA foreign_keys = ON');
            },
          ),
        );

  @override
  int get schemaVersion => 1;
}
