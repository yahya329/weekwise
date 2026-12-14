
enum EventType {
  lecture,
  quiz,
  exam,
  assignment,
  deadline,
  other,
}

enum EventStatus {
  pending,
  completed,
  missed,
}

class AcademicEvent {
  final int? id;
  final String title;
  final int? courseId;
  final EventType type;
  final DateTime dateTime;
  final String? description;
  final EventStatus status;

  const AcademicEvent({
    this.id,
    required this.title,
    this.courseId,
    required this.type,
    required this.dateTime,
    this.description,
    this.status = EventStatus.pending,
  });

  AcademicEvent copyWith({
    int? id,
    String? title,
    int? courseId,
    EventType? type,
    DateTime? dateTime,
    String? description,
    EventStatus? status,
  }) {
    return AcademicEvent(
      id: id ?? this.id,
      title: title ?? this.title,
      courseId: courseId ?? this.courseId,
      type: type ?? this.type,
      dateTime: dateTime ?? this.dateTime,
      description: description ?? this.description,
      status: status ?? this.status,
    );
  }
}
