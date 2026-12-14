
import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../entities/academic_event.dart';

class EventRepository {
  final AppDatabase database;

  EventRepository(this.database);

  // Add a new academic event
  Future<int> addEvent(AcademicEvent event) {
    return database.into(database.academicEvents).insert(
      AcademicEventsCompanion.insert(
        title: event.title,
        courseId: Value(event.courseId),
        type: event.type.name,
        eventDateTime: event.dateTime,
        description: Value(event.description),
        status: Value(event.status.name),
      ),
    );
  }

  // Get all events
  Future<List<AcademicEvent>> getAllEvents() async {
    final rows = await database.select(database.academicEvents).get();

    return rows.map(_mapToEvent).toList();
  }

  // Get event by ID
  Future<AcademicEvent?> getEventById(int id) async {
    final query = database.select(database.academicEvents)
      ..where((event) => event.id.equals(id));

    final row = await query.getSingleOrNull();

    return row == null ? null : _mapToEvent(row);
  }

  // Get events between two dates
  Future<List<AcademicEvent>> getEventsByDateRange(
      DateTime startDate,
      DateTime endDate,
      ) async {
    final query = database.select(database.academicEvents)
      ..where(
            (event) =>
        event.eventDateTime.isBiggerOrEqualValue(startDate) &
        event.eventDateTime.isSmallerThanValue(endDate),
      )
      ..orderBy([
            (event) => OrderingTerm.asc(event.eventDateTime),
      ]);

    final rows = await query.get();

    return rows.map(_mapToEvent).toList();
  }

  // Update an event
  Future<bool> updateEvent(AcademicEvent event) async {
    if (event.id == null) return false;

    final updatedRows = await (database.update(database.academicEvents)
      ..where((row) => row.id.equals(event.id!)))
        .write(
      AcademicEventsCompanion(
        title: Value(event.title),
        courseId: Value(event.courseId),
        type: Value(event.type.name),
        eventDateTime: Value(event.dateTime),
        description: Value(event.description),
        status: Value(event.status.name),
      ),
    );

    return updatedRows > 0;
  }

  // Update event status only
  Future<bool> updateEventStatus(
      int id,
      EventStatus status,
      ) async {
    final updatedRows = await (database.update(database.academicEvents)
      ..where((event) => event.id.equals(id)))
        .write(
      AcademicEventsCompanion(
        status: Value(status.name),
      ),
    );

    return updatedRows > 0;
  }

  // Delete event
  Future<int> deleteEvent(int id) {
    return (database.delete(database.academicEvents)
      ..where((event) => event.id.equals(id)))
        .go();
  }

  // Convert database row to AcademicEvent
  AcademicEvent _mapToEvent(AcademicEventData row) {
    return AcademicEvent(
      id: row.id,
      title: row.title,
      courseId: row.courseId,
      type: EventType.values.byName(row.type),
      dateTime: row.eventDateTime,
      description: row.description,
      status: EventStatus.values.byName(row.status),
    );
  }
}
