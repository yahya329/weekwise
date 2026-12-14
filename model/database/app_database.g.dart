// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CoursesTable extends Courses with TableInfo<$CoursesTable, CourseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CoursesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
      'code', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _assignmentWeightMeta =
      const VerificationMeta('assignmentWeight');
  @override
  late final GeneratedColumn<double> assignmentWeight = GeneratedColumn<double>(
      'assignment_weight', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _quizWeightMeta =
      const VerificationMeta('quizWeight');
  @override
  late final GeneratedColumn<double> quizWeight = GeneratedColumn<double>(
      'quiz_weight', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _midtermWeightMeta =
      const VerificationMeta('midtermWeight');
  @override
  late final GeneratedColumn<double> midtermWeight = GeneratedColumn<double>(
      'midterm_weight', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _finalWeightMeta =
      const VerificationMeta('finalWeight');
  @override
  late final GeneratedColumn<double> finalWeight = GeneratedColumn<double>(
      'final_weight', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        code,
        assignmentWeight,
        quizWeight,
        midtermWeight,
        finalWeight
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'courses';
  @override
  VerificationContext validateIntegrity(Insertable<CourseData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
          _codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    }
    if (data.containsKey('assignment_weight')) {
      context.handle(
          _assignmentWeightMeta,
          assignmentWeight.isAcceptableOrUnknown(
              data['assignment_weight']!, _assignmentWeightMeta));
    }
    if (data.containsKey('quiz_weight')) {
      context.handle(
          _quizWeightMeta,
          quizWeight.isAcceptableOrUnknown(
              data['quiz_weight']!, _quizWeightMeta));
    }
    if (data.containsKey('midterm_weight')) {
      context.handle(
          _midtermWeightMeta,
          midtermWeight.isAcceptableOrUnknown(
              data['midterm_weight']!, _midtermWeightMeta));
    }
    if (data.containsKey('final_weight')) {
      context.handle(
          _finalWeightMeta,
          finalWeight.isAcceptableOrUnknown(
              data['final_weight']!, _finalWeightMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      code: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code']),
      assignmentWeight: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}assignment_weight']),
      quizWeight: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}quiz_weight']),
      midtermWeight: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}midterm_weight']),
      finalWeight: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}final_weight']),
    );
  }

  @override
  $CoursesTable createAlias(String alias) {
    return $CoursesTable(attachedDatabase, alias);
  }
}

class CourseData extends DataClass implements Insertable<CourseData> {
  final int id;
  final String name;
  final String? code;
  final double? assignmentWeight;
  final double? quizWeight;
  final double? midtermWeight;
  final double? finalWeight;
  const CourseData(
      {required this.id,
      required this.name,
      this.code,
      this.assignmentWeight,
      this.quizWeight,
      this.midtermWeight,
      this.finalWeight});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || code != null) {
      map['code'] = Variable<String>(code);
    }
    if (!nullToAbsent || assignmentWeight != null) {
      map['assignment_weight'] = Variable<double>(assignmentWeight);
    }
    if (!nullToAbsent || quizWeight != null) {
      map['quiz_weight'] = Variable<double>(quizWeight);
    }
    if (!nullToAbsent || midtermWeight != null) {
      map['midterm_weight'] = Variable<double>(midtermWeight);
    }
    if (!nullToAbsent || finalWeight != null) {
      map['final_weight'] = Variable<double>(finalWeight);
    }
    return map;
  }

  CoursesCompanion toCompanion(bool nullToAbsent) {
    return CoursesCompanion(
      id: Value(id),
      name: Value(name),
      code: code == null && nullToAbsent ? const Value.absent() : Value(code),
      assignmentWeight: assignmentWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(assignmentWeight),
      quizWeight: quizWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(quizWeight),
      midtermWeight: midtermWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(midtermWeight),
      finalWeight: finalWeight == null && nullToAbsent
          ? const Value.absent()
          : Value(finalWeight),
    );
  }

  factory CourseData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String?>(json['code']),
      assignmentWeight: serializer.fromJson<double?>(json['assignmentWeight']),
      quizWeight: serializer.fromJson<double?>(json['quizWeight']),
      midtermWeight: serializer.fromJson<double?>(json['midtermWeight']),
      finalWeight: serializer.fromJson<double?>(json['finalWeight']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String?>(code),
      'assignmentWeight': serializer.toJson<double?>(assignmentWeight),
      'quizWeight': serializer.toJson<double?>(quizWeight),
      'midtermWeight': serializer.toJson<double?>(midtermWeight),
      'finalWeight': serializer.toJson<double?>(finalWeight),
    };
  }

  CourseData copyWith(
          {int? id,
          String? name,
          Value<String?> code = const Value.absent(),
          Value<double?> assignmentWeight = const Value.absent(),
          Value<double?> quizWeight = const Value.absent(),
          Value<double?> midtermWeight = const Value.absent(),
          Value<double?> finalWeight = const Value.absent()}) =>
      CourseData(
        id: id ?? this.id,
        name: name ?? this.name,
        code: code.present ? code.value : this.code,
        assignmentWeight: assignmentWeight.present
            ? assignmentWeight.value
            : this.assignmentWeight,
        quizWeight: quizWeight.present ? quizWeight.value : this.quizWeight,
        midtermWeight:
            midtermWeight.present ? midtermWeight.value : this.midtermWeight,
        finalWeight: finalWeight.present ? finalWeight.value : this.finalWeight,
      );
  CourseData copyWithCompanion(CoursesCompanion data) {
    return CourseData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      assignmentWeight: data.assignmentWeight.present
          ? data.assignmentWeight.value
          : this.assignmentWeight,
      quizWeight:
          data.quizWeight.present ? data.quizWeight.value : this.quizWeight,
      midtermWeight: data.midtermWeight.present
          ? data.midtermWeight.value
          : this.midtermWeight,
      finalWeight:
          data.finalWeight.present ? data.finalWeight.value : this.finalWeight,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('assignmentWeight: $assignmentWeight, ')
          ..write('quizWeight: $quizWeight, ')
          ..write('midtermWeight: $midtermWeight, ')
          ..write('finalWeight: $finalWeight')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, name, code, assignmentWeight, quizWeight, midtermWeight, finalWeight);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseData &&
          other.id == this.id &&
          other.name == this.name &&
          other.code == this.code &&
          other.assignmentWeight == this.assignmentWeight &&
          other.quizWeight == this.quizWeight &&
          other.midtermWeight == this.midtermWeight &&
          other.finalWeight == this.finalWeight);
}

class CoursesCompanion extends UpdateCompanion<CourseData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> code;
  final Value<double?> assignmentWeight;
  final Value<double?> quizWeight;
  final Value<double?> midtermWeight;
  final Value<double?> finalWeight;
  const CoursesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.assignmentWeight = const Value.absent(),
    this.quizWeight = const Value.absent(),
    this.midtermWeight = const Value.absent(),
    this.finalWeight = const Value.absent(),
  });
  CoursesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.code = const Value.absent(),
    this.assignmentWeight = const Value.absent(),
    this.quizWeight = const Value.absent(),
    this.midtermWeight = const Value.absent(),
    this.finalWeight = const Value.absent(),
  }) : name = Value(name);
  static Insertable<CourseData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? code,
    Expression<double>? assignmentWeight,
    Expression<double>? quizWeight,
    Expression<double>? midtermWeight,
    Expression<double>? finalWeight,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (assignmentWeight != null) 'assignment_weight': assignmentWeight,
      if (quizWeight != null) 'quiz_weight': quizWeight,
      if (midtermWeight != null) 'midterm_weight': midtermWeight,
      if (finalWeight != null) 'final_weight': finalWeight,
    });
  }

  CoursesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String?>? code,
      Value<double?>? assignmentWeight,
      Value<double?>? quizWeight,
      Value<double?>? midtermWeight,
      Value<double?>? finalWeight}) {
    return CoursesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      assignmentWeight: assignmentWeight ?? this.assignmentWeight,
      quizWeight: quizWeight ?? this.quizWeight,
      midtermWeight: midtermWeight ?? this.midtermWeight,
      finalWeight: finalWeight ?? this.finalWeight,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (assignmentWeight.present) {
      map['assignment_weight'] = Variable<double>(assignmentWeight.value);
    }
    if (quizWeight.present) {
      map['quiz_weight'] = Variable<double>(quizWeight.value);
    }
    if (midtermWeight.present) {
      map['midterm_weight'] = Variable<double>(midtermWeight.value);
    }
    if (finalWeight.present) {
      map['final_weight'] = Variable<double>(finalWeight.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CoursesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('assignmentWeight: $assignmentWeight, ')
          ..write('quizWeight: $quizWeight, ')
          ..write('midtermWeight: $midtermWeight, ')
          ..write('finalWeight: $finalWeight')
          ..write(')'))
        .toString();
  }
}

class $AcademicEventsTable extends AcademicEvents
    with TableInfo<$AcademicEventsTable, AcademicEventData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _courseIdMeta =
      const VerificationMeta('courseId');
  @override
  late final GeneratedColumn<int> courseId = GeneratedColumn<int>(
      'course_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventDateTimeMeta =
      const VerificationMeta('eventDateTime');
  @override
  late final GeneratedColumn<DateTime> eventDateTime =
      GeneratedColumn<DateTime>('event_date_time', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  @override
  List<GeneratedColumn> get $columns =>
      [id, title, courseId, type, eventDateTime, description, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_events';
  @override
  VerificationContext validateIntegrity(Insertable<AcademicEventData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('course_id')) {
      context.handle(_courseIdMeta,
          courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('event_date_time')) {
      context.handle(
          _eventDateTimeMeta,
          eventDateTime.isAcceptableOrUnknown(
              data['event_date_time']!, _eventDateTimeMeta));
    } else if (isInserting) {
      context.missing(_eventDateTimeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicEventData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicEventData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      courseId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}course_id']),
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      eventDateTime: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}event_date_time'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $AcademicEventsTable createAlias(String alias) {
    return $AcademicEventsTable(attachedDatabase, alias);
  }
}

class AcademicEventData extends DataClass
    implements Insertable<AcademicEventData> {
  final int id;
  final String title;
  final int? courseId;
  final String type;
  final DateTime eventDateTime;
  final String? description;
  final String status;
  const AcademicEventData(
      {required this.id,
      required this.title,
      this.courseId,
      required this.type,
      required this.eventDateTime,
      this.description,
      required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || courseId != null) {
      map['course_id'] = Variable<int>(courseId);
    }
    map['type'] = Variable<String>(type);
    map['event_date_time'] = Variable<DateTime>(eventDateTime);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  AcademicEventsCompanion toCompanion(bool nullToAbsent) {
    return AcademicEventsCompanion(
      id: Value(id),
      title: Value(title),
      courseId: courseId == null && nullToAbsent
          ? const Value.absent()
          : Value(courseId),
      type: Value(type),
      eventDateTime: Value(eventDateTime),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      status: Value(status),
    );
  }

  factory AcademicEventData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicEventData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      courseId: serializer.fromJson<int?>(json['courseId']),
      type: serializer.fromJson<String>(json['type']),
      eventDateTime: serializer.fromJson<DateTime>(json['eventDateTime']),
      description: serializer.fromJson<String?>(json['description']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'courseId': serializer.toJson<int?>(courseId),
      'type': serializer.toJson<String>(type),
      'eventDateTime': serializer.toJson<DateTime>(eventDateTime),
      'description': serializer.toJson<String?>(description),
      'status': serializer.toJson<String>(status),
    };
  }

  AcademicEventData copyWith(
          {int? id,
          String? title,
          Value<int?> courseId = const Value.absent(),
          String? type,
          DateTime? eventDateTime,
          Value<String?> description = const Value.absent(),
          String? status}) =>
      AcademicEventData(
        id: id ?? this.id,
        title: title ?? this.title,
        courseId: courseId.present ? courseId.value : this.courseId,
        type: type ?? this.type,
        eventDateTime: eventDateTime ?? this.eventDateTime,
        description: description.present ? description.value : this.description,
        status: status ?? this.status,
      );
  AcademicEventData copyWithCompanion(AcademicEventsCompanion data) {
    return AcademicEventData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      type: data.type.present ? data.type.value : this.type,
      eventDateTime: data.eventDateTime.present
          ? data.eventDateTime.value
          : this.eventDateTime,
      description:
          data.description.present ? data.description.value : this.description,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicEventData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('courseId: $courseId, ')
          ..write('type: $type, ')
          ..write('eventDateTime: $eventDateTime, ')
          ..write('description: $description, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, title, courseId, type, eventDateTime, description, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicEventData &&
          other.id == this.id &&
          other.title == this.title &&
          other.courseId == this.courseId &&
          other.type == this.type &&
          other.eventDateTime == this.eventDateTime &&
          other.description == this.description &&
          other.status == this.status);
}

class AcademicEventsCompanion extends UpdateCompanion<AcademicEventData> {
  final Value<int> id;
  final Value<String> title;
  final Value<int?> courseId;
  final Value<String> type;
  final Value<DateTime> eventDateTime;
  final Value<String?> description;
  final Value<String> status;
  const AcademicEventsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.courseId = const Value.absent(),
    this.type = const Value.absent(),
    this.eventDateTime = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
  });
  AcademicEventsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.courseId = const Value.absent(),
    required String type,
    required DateTime eventDateTime,
    this.description = const Value.absent(),
    this.status = const Value.absent(),
  })  : title = Value(title),
        type = Value(type),
        eventDateTime = Value(eventDateTime);
  static Insertable<AcademicEventData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<int>? courseId,
    Expression<String>? type,
    Expression<DateTime>? eventDateTime,
    Expression<String>? description,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (courseId != null) 'course_id': courseId,
      if (type != null) 'type': type,
      if (eventDateTime != null) 'event_date_time': eventDateTime,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
    });
  }

  AcademicEventsCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<int?>? courseId,
      Value<String>? type,
      Value<DateTime>? eventDateTime,
      Value<String?>? description,
      Value<String>? status}) {
    return AcademicEventsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      courseId: courseId ?? this.courseId,
      type: type ?? this.type,
      eventDateTime: eventDateTime ?? this.eventDateTime,
      description: description ?? this.description,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<int>(courseId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (eventDateTime.present) {
      map['event_date_time'] = Variable<DateTime>(eventDateTime.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicEventsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('courseId: $courseId, ')
          ..write('type: $type, ')
          ..write('eventDateTime: $eventDateTime, ')
          ..write('description: $description, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $AssessmentsTable extends Assessments
    with TableInfo<$AssessmentsTable, AssessmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AssessmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _courseIdMeta =
      const VerificationMeta('courseId');
  @override
  late final GeneratedColumn<int> courseId = GeneratedColumn<int>(
      'course_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalGradeMeta =
      const VerificationMeta('totalGrade');
  @override
  late final GeneratedColumn<double> totalGrade = GeneratedColumn<double>(
      'total_grade', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _obtainedGradeMeta =
      const VerificationMeta('obtainedGrade');
  @override
  late final GeneratedColumn<double> obtainedGrade = GeneratedColumn<double>(
      'obtained_grade', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _assessmentDateMeta =
      const VerificationMeta('assessmentDate');
  @override
  late final GeneratedColumn<DateTime> assessmentDate =
      GeneratedColumn<DateTime>('assessment_date', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, courseId, type, title, totalGrade, obtainedGrade, assessmentDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'assessments';
  @override
  VerificationContext validateIntegrity(Insertable<AssessmentData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('course_id')) {
      context.handle(_courseIdMeta,
          courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta));
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('total_grade')) {
      context.handle(
          _totalGradeMeta,
          totalGrade.isAcceptableOrUnknown(
              data['total_grade']!, _totalGradeMeta));
    } else if (isInserting) {
      context.missing(_totalGradeMeta);
    }
    if (data.containsKey('obtained_grade')) {
      context.handle(
          _obtainedGradeMeta,
          obtainedGrade.isAcceptableOrUnknown(
              data['obtained_grade']!, _obtainedGradeMeta));
    }
    if (data.containsKey('assessment_date')) {
      context.handle(
          _assessmentDateMeta,
          assessmentDate.isAcceptableOrUnknown(
              data['assessment_date']!, _assessmentDateMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AssessmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AssessmentData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      courseId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}course_id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      totalGrade: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_grade'])!,
      obtainedGrade: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}obtained_grade']),
      assessmentDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}assessment_date']),
    );
  }

  @override
  $AssessmentsTable createAlias(String alias) {
    return $AssessmentsTable(attachedDatabase, alias);
  }
}

class AssessmentData extends DataClass implements Insertable<AssessmentData> {
  final int id;
  final int courseId;
  final String type;
  final String title;
  final double totalGrade;
  final double? obtainedGrade;
  final DateTime? assessmentDate;
  const AssessmentData(
      {required this.id,
      required this.courseId,
      required this.type,
      required this.title,
      required this.totalGrade,
      this.obtainedGrade,
      this.assessmentDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['course_id'] = Variable<int>(courseId);
    map['type'] = Variable<String>(type);
    map['title'] = Variable<String>(title);
    map['total_grade'] = Variable<double>(totalGrade);
    if (!nullToAbsent || obtainedGrade != null) {
      map['obtained_grade'] = Variable<double>(obtainedGrade);
    }
    if (!nullToAbsent || assessmentDate != null) {
      map['assessment_date'] = Variable<DateTime>(assessmentDate);
    }
    return map;
  }

  AssessmentsCompanion toCompanion(bool nullToAbsent) {
    return AssessmentsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      type: Value(type),
      title: Value(title),
      totalGrade: Value(totalGrade),
      obtainedGrade: obtainedGrade == null && nullToAbsent
          ? const Value.absent()
          : Value(obtainedGrade),
      assessmentDate: assessmentDate == null && nullToAbsent
          ? const Value.absent()
          : Value(assessmentDate),
    );
  }

  factory AssessmentData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AssessmentData(
      id: serializer.fromJson<int>(json['id']),
      courseId: serializer.fromJson<int>(json['courseId']),
      type: serializer.fromJson<String>(json['type']),
      title: serializer.fromJson<String>(json['title']),
      totalGrade: serializer.fromJson<double>(json['totalGrade']),
      obtainedGrade: serializer.fromJson<double?>(json['obtainedGrade']),
      assessmentDate: serializer.fromJson<DateTime?>(json['assessmentDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'courseId': serializer.toJson<int>(courseId),
      'type': serializer.toJson<String>(type),
      'title': serializer.toJson<String>(title),
      'totalGrade': serializer.toJson<double>(totalGrade),
      'obtainedGrade': serializer.toJson<double?>(obtainedGrade),
      'assessmentDate': serializer.toJson<DateTime?>(assessmentDate),
    };
  }

  AssessmentData copyWith(
          {int? id,
          int? courseId,
          String? type,
          String? title,
          double? totalGrade,
          Value<double?> obtainedGrade = const Value.absent(),
          Value<DateTime?> assessmentDate = const Value.absent()}) =>
      AssessmentData(
        id: id ?? this.id,
        courseId: courseId ?? this.courseId,
        type: type ?? this.type,
        title: title ?? this.title,
        totalGrade: totalGrade ?? this.totalGrade,
        obtainedGrade:
            obtainedGrade.present ? obtainedGrade.value : this.obtainedGrade,
        assessmentDate:
            assessmentDate.present ? assessmentDate.value : this.assessmentDate,
      );
  AssessmentData copyWithCompanion(AssessmentsCompanion data) {
    return AssessmentData(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      type: data.type.present ? data.type.value : this.type,
      title: data.title.present ? data.title.value : this.title,
      totalGrade:
          data.totalGrade.present ? data.totalGrade.value : this.totalGrade,
      obtainedGrade: data.obtainedGrade.present
          ? data.obtainedGrade.value
          : this.obtainedGrade,
      assessmentDate: data.assessmentDate.present
          ? data.assessmentDate.value
          : this.assessmentDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AssessmentData(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('totalGrade: $totalGrade, ')
          ..write('obtainedGrade: $obtainedGrade, ')
          ..write('assessmentDate: $assessmentDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, courseId, type, title, totalGrade, obtainedGrade, assessmentDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AssessmentData &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.type == this.type &&
          other.title == this.title &&
          other.totalGrade == this.totalGrade &&
          other.obtainedGrade == this.obtainedGrade &&
          other.assessmentDate == this.assessmentDate);
}

class AssessmentsCompanion extends UpdateCompanion<AssessmentData> {
  final Value<int> id;
  final Value<int> courseId;
  final Value<String> type;
  final Value<String> title;
  final Value<double> totalGrade;
  final Value<double?> obtainedGrade;
  final Value<DateTime?> assessmentDate;
  const AssessmentsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.type = const Value.absent(),
    this.title = const Value.absent(),
    this.totalGrade = const Value.absent(),
    this.obtainedGrade = const Value.absent(),
    this.assessmentDate = const Value.absent(),
  });
  AssessmentsCompanion.insert({
    this.id = const Value.absent(),
    required int courseId,
    required String type,
    required String title,
    required double totalGrade,
    this.obtainedGrade = const Value.absent(),
    this.assessmentDate = const Value.absent(),
  })  : courseId = Value(courseId),
        type = Value(type),
        title = Value(title),
        totalGrade = Value(totalGrade);
  static Insertable<AssessmentData> custom({
    Expression<int>? id,
    Expression<int>? courseId,
    Expression<String>? type,
    Expression<String>? title,
    Expression<double>? totalGrade,
    Expression<double>? obtainedGrade,
    Expression<DateTime>? assessmentDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (type != null) 'type': type,
      if (title != null) 'title': title,
      if (totalGrade != null) 'total_grade': totalGrade,
      if (obtainedGrade != null) 'obtained_grade': obtainedGrade,
      if (assessmentDate != null) 'assessment_date': assessmentDate,
    });
  }

  AssessmentsCompanion copyWith(
      {Value<int>? id,
      Value<int>? courseId,
      Value<String>? type,
      Value<String>? title,
      Value<double>? totalGrade,
      Value<double?>? obtainedGrade,
      Value<DateTime?>? assessmentDate}) {
    return AssessmentsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      type: type ?? this.type,
      title: title ?? this.title,
      totalGrade: totalGrade ?? this.totalGrade,
      obtainedGrade: obtainedGrade ?? this.obtainedGrade,
      assessmentDate: assessmentDate ?? this.assessmentDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<int>(courseId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (totalGrade.present) {
      map['total_grade'] = Variable<double>(totalGrade.value);
    }
    if (obtainedGrade.present) {
      map['obtained_grade'] = Variable<double>(obtainedGrade.value);
    }
    if (assessmentDate.present) {
      map['assessment_date'] = Variable<DateTime>(assessmentDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AssessmentsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('totalGrade: $totalGrade, ')
          ..write('obtainedGrade: $obtainedGrade, ')
          ..write('assessmentDate: $assessmentDate')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CoursesTable courses = $CoursesTable(this);
  late final $AcademicEventsTable academicEvents = $AcademicEventsTable(this);
  late final $AssessmentsTable assessments = $AssessmentsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [courses, academicEvents, assessments];
}

typedef $$CoursesTableCreateCompanionBuilder = CoursesCompanion Function({
  Value<int> id,
  required String name,
  Value<String?> code,
  Value<double?> assignmentWeight,
  Value<double?> quizWeight,
  Value<double?> midtermWeight,
  Value<double?> finalWeight,
});
typedef $$CoursesTableUpdateCompanionBuilder = CoursesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String?> code,
  Value<double?> assignmentWeight,
  Value<double?> quizWeight,
  Value<double?> midtermWeight,
  Value<double?> finalWeight,
});

class $$CoursesTableFilterComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get assignmentWeight => $composableBuilder(
      column: $table.assignmentWeight,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get quizWeight => $composableBuilder(
      column: $table.quizWeight, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get midtermWeight => $composableBuilder(
      column: $table.midtermWeight, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get finalWeight => $composableBuilder(
      column: $table.finalWeight, builder: (column) => ColumnFilters(column));
}

class $$CoursesTableOrderingComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get assignmentWeight => $composableBuilder(
      column: $table.assignmentWeight,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get quizWeight => $composableBuilder(
      column: $table.quizWeight, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get midtermWeight => $composableBuilder(
      column: $table.midtermWeight,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get finalWeight => $composableBuilder(
      column: $table.finalWeight, builder: (column) => ColumnOrderings(column));
}

class $$CoursesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<double> get assignmentWeight => $composableBuilder(
      column: $table.assignmentWeight, builder: (column) => column);

  GeneratedColumn<double> get quizWeight => $composableBuilder(
      column: $table.quizWeight, builder: (column) => column);

  GeneratedColumn<double> get midtermWeight => $composableBuilder(
      column: $table.midtermWeight, builder: (column) => column);

  GeneratedColumn<double> get finalWeight => $composableBuilder(
      column: $table.finalWeight, builder: (column) => column);
}

class $$CoursesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CoursesTable,
    CourseData,
    $$CoursesTableFilterComposer,
    $$CoursesTableOrderingComposer,
    $$CoursesTableAnnotationComposer,
    $$CoursesTableCreateCompanionBuilder,
    $$CoursesTableUpdateCompanionBuilder,
    (CourseData, BaseReferences<_$AppDatabase, $CoursesTable, CourseData>),
    CourseData,
    PrefetchHooks Function()> {
  $$CoursesTableTableManager(_$AppDatabase db, $CoursesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CoursesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CoursesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CoursesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> code = const Value.absent(),
            Value<double?> assignmentWeight = const Value.absent(),
            Value<double?> quizWeight = const Value.absent(),
            Value<double?> midtermWeight = const Value.absent(),
            Value<double?> finalWeight = const Value.absent(),
          }) =>
              CoursesCompanion(
            id: id,
            name: name,
            code: code,
            assignmentWeight: assignmentWeight,
            quizWeight: quizWeight,
            midtermWeight: midtermWeight,
            finalWeight: finalWeight,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String?> code = const Value.absent(),
            Value<double?> assignmentWeight = const Value.absent(),
            Value<double?> quizWeight = const Value.absent(),
            Value<double?> midtermWeight = const Value.absent(),
            Value<double?> finalWeight = const Value.absent(),
          }) =>
              CoursesCompanion.insert(
            id: id,
            name: name,
            code: code,
            assignmentWeight: assignmentWeight,
            quizWeight: quizWeight,
            midtermWeight: midtermWeight,
            finalWeight: finalWeight,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CoursesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CoursesTable,
    CourseData,
    $$CoursesTableFilterComposer,
    $$CoursesTableOrderingComposer,
    $$CoursesTableAnnotationComposer,
    $$CoursesTableCreateCompanionBuilder,
    $$CoursesTableUpdateCompanionBuilder,
    (CourseData, BaseReferences<_$AppDatabase, $CoursesTable, CourseData>),
    CourseData,
    PrefetchHooks Function()>;
typedef $$AcademicEventsTableCreateCompanionBuilder = AcademicEventsCompanion
    Function({
  Value<int> id,
  required String title,
  Value<int?> courseId,
  required String type,
  required DateTime eventDateTime,
  Value<String?> description,
  Value<String> status,
});
typedef $$AcademicEventsTableUpdateCompanionBuilder = AcademicEventsCompanion
    Function({
  Value<int> id,
  Value<String> title,
  Value<int?> courseId,
  Value<String> type,
  Value<DateTime> eventDateTime,
  Value<String?> description,
  Value<String> status,
});

class $$AcademicEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AcademicEventsTable> {
  $$AcademicEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get courseId => $composableBuilder(
      column: $table.courseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get eventDateTime => $composableBuilder(
      column: $table.eventDateTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));
}

class $$AcademicEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AcademicEventsTable> {
  $$AcademicEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get courseId => $composableBuilder(
      column: $table.courseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get eventDateTime => $composableBuilder(
      column: $table.eventDateTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));
}

class $$AcademicEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AcademicEventsTable> {
  $$AcademicEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get eventDateTime => $composableBuilder(
      column: $table.eventDateTime, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$AcademicEventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AcademicEventsTable,
    AcademicEventData,
    $$AcademicEventsTableFilterComposer,
    $$AcademicEventsTableOrderingComposer,
    $$AcademicEventsTableAnnotationComposer,
    $$AcademicEventsTableCreateCompanionBuilder,
    $$AcademicEventsTableUpdateCompanionBuilder,
    (
      AcademicEventData,
      BaseReferences<_$AppDatabase, $AcademicEventsTable, AcademicEventData>
    ),
    AcademicEventData,
    PrefetchHooks Function()> {
  $$AcademicEventsTableTableManager(
      _$AppDatabase db, $AcademicEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<int?> courseId = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<DateTime> eventDateTime = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String> status = const Value.absent(),
          }) =>
              AcademicEventsCompanion(
            id: id,
            title: title,
            courseId: courseId,
            type: type,
            eventDateTime: eventDateTime,
            description: description,
            status: status,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            Value<int?> courseId = const Value.absent(),
            required String type,
            required DateTime eventDateTime,
            Value<String?> description = const Value.absent(),
            Value<String> status = const Value.absent(),
          }) =>
              AcademicEventsCompanion.insert(
            id: id,
            title: title,
            courseId: courseId,
            type: type,
            eventDateTime: eventDateTime,
            description: description,
            status: status,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AcademicEventsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AcademicEventsTable,
    AcademicEventData,
    $$AcademicEventsTableFilterComposer,
    $$AcademicEventsTableOrderingComposer,
    $$AcademicEventsTableAnnotationComposer,
    $$AcademicEventsTableCreateCompanionBuilder,
    $$AcademicEventsTableUpdateCompanionBuilder,
    (
      AcademicEventData,
      BaseReferences<_$AppDatabase, $AcademicEventsTable, AcademicEventData>
    ),
    AcademicEventData,
    PrefetchHooks Function()>;
typedef $$AssessmentsTableCreateCompanionBuilder = AssessmentsCompanion
    Function({
  Value<int> id,
  required int courseId,
  required String type,
  required String title,
  required double totalGrade,
  Value<double?> obtainedGrade,
  Value<DateTime?> assessmentDate,
});
typedef $$AssessmentsTableUpdateCompanionBuilder = AssessmentsCompanion
    Function({
  Value<int> id,
  Value<int> courseId,
  Value<String> type,
  Value<String> title,
  Value<double> totalGrade,
  Value<double?> obtainedGrade,
  Value<DateTime?> assessmentDate,
});

class $$AssessmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AssessmentsTable> {
  $$AssessmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get courseId => $composableBuilder(
      column: $table.courseId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalGrade => $composableBuilder(
      column: $table.totalGrade, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get obtainedGrade => $composableBuilder(
      column: $table.obtainedGrade, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get assessmentDate => $composableBuilder(
      column: $table.assessmentDate,
      builder: (column) => ColumnFilters(column));
}

class $$AssessmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AssessmentsTable> {
  $$AssessmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get courseId => $composableBuilder(
      column: $table.courseId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalGrade => $composableBuilder(
      column: $table.totalGrade, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get obtainedGrade => $composableBuilder(
      column: $table.obtainedGrade,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get assessmentDate => $composableBuilder(
      column: $table.assessmentDate,
      builder: (column) => ColumnOrderings(column));
}

class $$AssessmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AssessmentsTable> {
  $$AssessmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get courseId =>
      $composableBuilder(column: $table.courseId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get totalGrade => $composableBuilder(
      column: $table.totalGrade, builder: (column) => column);

  GeneratedColumn<double> get obtainedGrade => $composableBuilder(
      column: $table.obtainedGrade, builder: (column) => column);

  GeneratedColumn<DateTime> get assessmentDate => $composableBuilder(
      column: $table.assessmentDate, builder: (column) => column);
}

class $$AssessmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AssessmentsTable,
    AssessmentData,
    $$AssessmentsTableFilterComposer,
    $$AssessmentsTableOrderingComposer,
    $$AssessmentsTableAnnotationComposer,
    $$AssessmentsTableCreateCompanionBuilder,
    $$AssessmentsTableUpdateCompanionBuilder,
    (
      AssessmentData,
      BaseReferences<_$AppDatabase, $AssessmentsTable, AssessmentData>
    ),
    AssessmentData,
    PrefetchHooks Function()> {
  $$AssessmentsTableTableManager(_$AppDatabase db, $AssessmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AssessmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AssessmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AssessmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> courseId = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<double> totalGrade = const Value.absent(),
            Value<double?> obtainedGrade = const Value.absent(),
            Value<DateTime?> assessmentDate = const Value.absent(),
          }) =>
              AssessmentsCompanion(
            id: id,
            courseId: courseId,
            type: type,
            title: title,
            totalGrade: totalGrade,
            obtainedGrade: obtainedGrade,
            assessmentDate: assessmentDate,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int courseId,
            required String type,
            required String title,
            required double totalGrade,
            Value<double?> obtainedGrade = const Value.absent(),
            Value<DateTime?> assessmentDate = const Value.absent(),
          }) =>
              AssessmentsCompanion.insert(
            id: id,
            courseId: courseId,
            type: type,
            title: title,
            totalGrade: totalGrade,
            obtainedGrade: obtainedGrade,
            assessmentDate: assessmentDate,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AssessmentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AssessmentsTable,
    AssessmentData,
    $$AssessmentsTableFilterComposer,
    $$AssessmentsTableOrderingComposer,
    $$AssessmentsTableAnnotationComposer,
    $$AssessmentsTableCreateCompanionBuilder,
    $$AssessmentsTableUpdateCompanionBuilder,
    (
      AssessmentData,
      BaseReferences<_$AppDatabase, $AssessmentsTable, AssessmentData>
    ),
    AssessmentData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CoursesTableTableManager get courses =>
      $$CoursesTableTableManager(_db, _db.courses);
  $$AcademicEventsTableTableManager get academicEvents =>
      $$AcademicEventsTableTableManager(_db, _db.academicEvents);
  $$AssessmentsTableTableManager get assessments =>
      $$AssessmentsTableTableManager(_db, _db.assessments);
}
