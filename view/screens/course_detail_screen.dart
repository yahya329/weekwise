import 'package:flutter/material.dart';
import '../widgets/planner_mock_data.dart';
import '../widgets/progress_indicator.dart';

// shashet tafaseel el madda w taqseem el assessments beta3etha
class CourseDetailScreen extends StatelessWidget {
  final CourseProgressData course;

  const CourseDetailScreen({
    super.key,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(course.courseCode),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // card el molakhas el 3am lel madda
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.courseName,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  AcademicProgressIndicator(
                    progress: course.progressPercentage,
                    height: 12,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Achieved Points',
                        style: theme.textTheme.bodyMedium,
                      ),
                      Text(
                        '${course.achievedPoints.toStringAsFixed(1)} / ${course.totalPoints.toStringAsFixed(1)} pts',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          Text(
            'Assessment Breakdown',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // قائمة الـ assessments بتاعت المادة
          if (course.assessments.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: Text('No assessments recorded yet.')),
            )
          else
            ...course.assessments.map((item) {
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: item.isGraded
                        ? Colors.green.withOpacity(0.12)
                        : Colors.grey.withOpacity(0.15),
                    child: Icon(
                      item.isGraded ? Icons.check : Icons.hourglass_empty,
                      color: item.isGraded ? Colors.green.shade700 : Colors.grey.shade700,
                    ),
                  ),
                  title: Text(
                    item.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(item.isGraded ? 'Graded' : 'Pending'),
                  trailing: Text(
                    item.isGraded
                        ? '${item.achievedPoints.toStringAsFixed(1)} / ${item.totalPoints.toStringAsFixed(1)}'
                        : '-- / ${item.totalPoints.toStringAsFixed(1)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
