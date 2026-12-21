
import 'package:flutter_test/flutter_test.dart';
import 'package:weekwise/model/database/app_database.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase();
  });

  tearDown(() async {
    await database.close();
  });

  test('database can be created', () async {
    expect(database, isNotNull);
  });

  test('database contains all required tables', () async {
    final courses = await database.select(database.courses).get();
    final events = await database.select(database.academicEvents).get();
    final assessments = await database.select(database.assessments).get();

    expect(courses, isEmpty);
    expect(events, isEmpty);
    expect(assessments, isEmpty);
  });

  test('SQLite foreign keys are enabled', () async {
    final result = await database
        .customSelect('PRAGMA foreign_keys')
        .getSingle();

    expect(result.data['foreign_keys'], 1);
  });

  test('database can execute insert and read operations', () async {
    await database.into(database.courses).insert(
      CoursesCompanion.insert(name: 'Computer Networks'),
    );

    final courses = await database.select(database.courses).get();

    expect(courses, hasLength(1));
    expect(courses.first.name, 'Computer Networks');
  });
}
