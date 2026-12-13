import 'package:flutter/material.dart';
import 'planner_mock_data.dart';

// card el event elly byezhar fel jadwal el esboo3y
class EventCard extends StatelessWidget {
  final AcademicEvent event;
  final VoidCallback onTap;
  final ValueChanged<EventStatus>? onStatusChanged;

  const EventCard({
    super.key,
    required this.event,
    required this.onTap,
    this.onStatusChanged,
  });

  // lawn el badge 3ala 7asab 7alet el event
  Color _statusColor(EventStatus status) {
    switch (status) {
      case EventStatus.completed:
        return Colors.green.shade700;
      case EventStatus.missed:
        return Colors.red.shade700;
      case EventStatus.upcoming:
        return Colors.blue.shade700;
    }
  }

  String _statusLabel(EventStatus status) {
    switch (status) {
      case EventStatus.completed:
        return 'Completed';
      case EventStatus.missed:
        return 'Missed';
      case EventStatus.upcoming:
        return 'Upcoming';
    }
  }

  IconData _typeIcon(EventType type) {
    switch (type) {
      case EventType.lecture:
        return Icons.menu_book_outlined;
      case EventType.quiz:
        return Icons.quiz_outlined;
      case EventType.exam:
        return Icons.assignment_late_outlined;
      case EventType.assignment:
        return Icons.edit_note_outlined;
      case EventType.project:
        return Icons.folder_special_outlined;
    }
  }

  String _formatDateTime(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '${dt.day}/${dt.month}/${dt.year} • $hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final badgeColor = _statusColor(event.status);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: badgeColor.withOpacity(0.12),
                    child: Icon(_typeIcon(event.type), color: badgeColor, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            // law khelis ben7ot khat 3ala el esm
                            decoration: event.status == EventStatus.completed
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          event.courseName,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _statusLabel(event.status),
                      style: TextStyle(
                        color: badgeColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _formatDateTime(event.dateTime),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                  // zorar sareef ye3mel el event completed men barra 3ala tool
                  if (onStatusChanged != null && event.status == EventStatus.upcoming)
                    TextButton.icon(
                      onPressed: () => onStatusChanged!(EventStatus.completed),
                      icon: const Icon(Icons.check_circle_outline, size: 18),
                      label: const Text('Done'),
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}