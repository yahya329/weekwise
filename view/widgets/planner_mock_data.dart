import 'package:flutter/foundation.dart';

// 7alat el event (Lsa gay, khelis, fat)
enum EventStatus { upcoming, completed, missed }

// anwa3 el events elly 3andena
enum EventType { lecture, quiz, exam, assignment, project }

// model el event el mo2akat le7ad ma member 2 yegehz el database entities
class AcademicEvent {
  final String id;
  final String title;
  final String courseId;
  final String courseName;
  final EventType type;
  final DateTime dateTime;
  final String? location;
  final String? notes;
  final EventStatus status;

  const AcademicEvent({
    required this.id,
    required this.title,
    required this.courseId,
    required this.courseName,
    required this.type,
    required this.dateTime,
    this.location,
    this.notes,
    this.status = EventStatus.upcoming,
  });

  AcademicEvent copyWith({
    String? title,
    String? courseId,
    String? courseName,
    EventType? type,
    DateTime? dateTime,
    String? location,
    String? notes,
    EventStatus? status,
  }) {
    return AcademicEvent(
      id: id,
      title: title ?? this.title,
      courseId: courseId ?? this.courseId,
      courseName: courseName ?? this.courseName,
      type: type ?? this.type,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      notes: notes ?? this.notes,
      status: status ?? this.status,
    );
  }
}

// kol assessment gowa el madda
class AssessmentItem {
  final String id;
  final String title;
  final double achievedPoints;
  final double totalPoints;
  final bool isGraded;

  const AssessmentItem({
    required this.id,
    required this.title,
    required this.achievedPoints,
    required this.totalPoints,
    required this.isGraded,
  });
}

// el progress beta3 el madda (el 7esabat bteegy gahza men member 3)
class CourseProgressData {
  final String courseId;
  final String courseCode;
  final String courseName;
  final double achievedPoints;
  final double totalPoints;
  final double progressPercentage; // mn 0.0 le 1.0
  final List<AssessmentItem> assessments;

  const CourseProgressData({
    required this.courseId,
    required this.courseCode,
    required this.courseName,
    required this.achievedPoints,
    required this.totalPoints,
    required this.progressPercentage,
    required this.assessments,
  });
}

// mock data 3ashan neshaghal el UI w ne-test le7ad ma el repo yegehz
class PlannerMockData {
  static List<AcademicEvent> getInitialEvents() {
    final now = DateTime.now();
    // awel youm fel esboo3 el 7aly (el sabt)
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));

    return [
      AcademicEvent(
        id: 'evt_1',
        title: 'Mobile Computing Lecture 6',
        courseId: 'cs401',
        courseName: 'Mobile Computing',
        type: EventType.lecture,
        dateTime: DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day + 1, 10, 0),
        location: 'Hall B - Building 2',
        notes: 'Bring laptop for Flutter & Drift hands-on.',
        status: EventStatus.completed,
      ),
      AcademicEvent(
        id: 'evt_2',
        title: 'Database Systems Quiz 2',
        courseId: 'cs305',
        courseName: 'Database Systems',
        type: EventType.quiz,
        dateTime: DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day + 2, 12, 30),
        location: 'Lab 4',
        notes: 'Covers SQL joins and indexing.',
        status: EventStatus.upcoming,
      ),
      AcademicEvent(
        id: 'evt_3',
        title: 'Software Engineering Phase 2',
        courseId: 'cs402',
        courseName: 'Software Engineering',
        type: EventType.project,
        dateTime: DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day + 4, 23, 59),
        location: 'GitHub Submission',
        notes: 'Complete Weekly Planner & Notifications module.',
        status: EventStatus.upcoming,
      ),
      AcademicEvent(
        id: 'evt_4',
        title: 'Operating Systems Assignment 1',
        courseId: 'cs301',
        courseName: 'Operating Systems',
        type: EventType.assignment,
        dateTime: DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day, 18, 0),
        location: 'LMS Portal',
        notes: 'Process scheduling simulation.',
        status: EventStatus.missed,
      ),
    ];
  }

  // data gahza lel mawad (hatetbadel be grade calculator beta3 member 3)
  static List<CourseProgressData> getCoursesProgress() {
    return const [
      CourseProgressData(
        courseId: 'cs401',
        courseCode: 'CS 401',
        courseName: 'Mobile Computing',
        achievedPoints: 34.0,
        totalPoints: 40.0,
        progressPercentage: 0.85,
        assessments: [
          AssessmentItem(id: 'a1', title: 'Quiz 1', achievedPoints: 9.0, totalPoints: 10.0, isGraded: true),
          AssessmentItem(id: 'a2', title: 'Midterm Exam', achievedPoints: 16.0, totalPoints: 20.0, isGraded: true),
          AssessmentItem(id: 'a3', title: 'Lab Assignment 1', achievedPoints: 9.0, totalPoints: 10.0, isGraded: true),
          AssessmentItem(id: 'a4', title: 'Final Project', achievedPoints: 0.0, totalPoints: 60.0, isGraded: false),
        ],