import 'package:flutter/material.dart';
import '../widgets/course_progress_card.dart';
import '../widgets/planner_mock_data.dart';
import 'course_detail_screen.dart';

// shashet el academic progress w el deadlines el gaya
class ProgressScreen extends StatelessWidget {
  final List<CourseProgressData>? courses;
  final List<AcademicEvent>? upcomingDeadlines;

  const ProgressScreen({
    super.key,
    this.courses,
    this.upcomingDeadlines,
  });

  String _formatDeadline(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '${dt.day}/${dt.month} • $hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // benesta3mel el mock data law el repo lsa mesh marboot
    final courseList = courses ?? PlannerMockData.getCoursesProgress();

    // bengeeb el deadlines el gaya bas (assignments, projects, quizzes, exams)
    final allEvents = upcomingDeadlines ?? PlannerMockData.getInitialEvents();
    final deadlines = allEvents
        .where((e) =>
            e.status == EventStatus.upcoming &&
            e.type != EventType.lecture)
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Academic Progress'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
            child: Text(
              'Enrolled Courses',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...courseList.map(
            (course) => CourseProgressCard(
              course: course,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CourseDetailScreen(course: course),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              'Upcoming Academic Deadlines',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          if (deadlines.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text('No upcoming deadlines!'),
            )
          else
            ...deadlines.map(
              (event) => Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.orange.withOpacity(0.15),
                    child: Icon(
                      Icons.event_available,
                      color: Colors.orange.shade800,
                    ),
                  ),
                  title: Text(
                    event.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(event.courseName),
                  trailing: Text(
                    _formatDeadline(event.dateTime),
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.orange.shade800,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}