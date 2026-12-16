import 'package:flutter_test/flutter_test.dart';
import 'package:weekwise/model/database/app_database.dart';
import 'package:weekwise/model/entities/academic_event.dart';
import 'package:weekwise/model/repo/event_repository.dart';

void main() {
  test('a confirmed event is saved and returned for its week', () async {
    final database = AppDatabase();
    addTearDown(database.close);
    final repository = EventRepository(database);

    final proposed = AcademicEvent(
      title: 'Embedded Systems Quiz',
      type: EventType.quiz,
      dateTime: DateTime(2026, 12, 22, 9),
    );

    final id = await repository.addEvent(proposed);
    final week = await repository.getEventsByDateRange(
      DateTime(2026, 12, 19),
      DateTime(2026, 12, 26),
    );

    expect(week.map((e) => e.id), contains(id));
    expect(week.single.title, proposed.title);
  });
}
