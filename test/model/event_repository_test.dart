
import 'package:flutter_test/flutter_test.dart';
import 'package:weekwise/model/database/app_database.dart';
import 'package:weekwise/model/entities/academic_event.dart';
import 'package:weekwise/model/entities/course.dart';
import 'package:weekwise/model/repo/course_repository.dart';
import 'package:weekwise/model/repo/event_repository.dart';

void main() {
  late AppDatabase database;
  late EventRepository repository;

  setUp(() {
    database = AppDatabase();
    repository = EventRepository(database);
  });

  tearDown(() => database.close());

  AcademicEvent quiz({
    String title = 'Quiz 1',
    DateTime? at,
    int? courseId,
  }) {
    return AcademicEvent(
      title: title,
      type: EventType.quiz,
      dateTime: at ?? DateTime(2026, 12, 20, 10, 30),
      courseId: courseId,
    );
  }

  test('adds an event and reads it back with status pending', () async {
    final id = await repository.addEvent(quiz());

    final event = await repository.getEventById(id);

    expect(event, isNotNull);
    expect(event!.title, 'Quiz 1');
    expect(event.type, EventType.quiz);
    expect(event.dateTime, DateTime(2026, 12, 20, 10, 30));
    expect(event.status, EventStatus.pending);
  });

  test('date range includes the start, excludes the end, and sorts', () async {
    final start = DateTime(2026, 12, 19);
    final end = DateTime(2026, 12, 26);

    await repository.addEvent(
      quiz(title: 'later', at: DateTime(2026, 12, 22)),
    );
    await repository.addEvent(quiz(title: 'at start', at: start));
    await repository.addEvent(quiz(title: 'at end', at: end));
    await repository.addEvent(
      quiz(title: 'before', at: DateTime(2026, 12, 18)),
    );

    final events = await repository.getEventsByDateRange(start, end);

    expect(events.map((e) => e.title), ['at start', 'later']);
  });

  test('updates an event', () async {
    final id = await repository.addEvent(quiz());
    final saved = (await repository.getEventById(id))!;

    final ok = await repository.updateEvent(
      saved.copyWith(title: 'Quiz 2'),
    );

    expect(ok, isTrue);
    expect((await repository.getEventById(id))!.title, 'Quiz 2');
  });

  test('updates the status only', () async {
    final id = await repository.addEvent(quiz());

    await repository.updateEventStatus(id, EventStatus.completed);

    final event = (await repository.getEventById(id))!;
    expect(event.status, EventStatus.completed);
    expect(event.title, 'Quiz 1');
  });

  test('returns false when updating a missing event', () async {
    expect(
      await repository.updateEventStatus(999, EventStatus.missed),
      isFalse,
    );
  });

  test('deletes an event', () async {
    final id = await repository.addEvent(quiz());

    expect(await repository.deleteEvent(id), 1);
    expect(await repository.getEventById(id), isNull);
  });

  test('deleting a course keeps its events and clears courseId', () async {
    final courses = CourseRepository(database);
    final courseId = await courses.addCourse(const Course(name: 'DB'));
    final eventId = await repository.addEvent(quiz(courseId: courseId));

    await courses.deleteCourse(courseId);

    final event = await repository.getEventById(eventId);
    expect(event, isNotNull);
    expect(event!.courseId, isNull);
  });

  test('returns all events', () async {
    await repository.addEvent(quiz(title: 'Quiz 1'));
    await repository.addEvent(quiz(title: 'Quiz 2'));

    final events = await repository.getAllEvents();

    expect(events, hasLength(2));
  });

  test('returns null when event does not exist', () async {
    final event = await repository.getEventById(999);

    expect(event, isNull);
  });

  test('does not update an event without an id', () async {
    final result = await repository.updateEvent(quiz());

    expect(result, isFalse);
  });

  test('returns zero when deleting a non-existing event', () async {
    final result = await repository.deleteEvent(999);

    expect(result, 0);
  });
}
