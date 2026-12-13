import 'package:flutter/material.dart';
import '../../controller/notifications/notification_scheduler.dart';
import '../widgets/event_card.dart';
import '../widgets/planner_mock_data.dart';
import '../widgets/weekly_navigation.dart';
import 'event_detail_screen.dart';
import 'progress_screen.dart';

// el shasha el ra2eeseya lel jadwal el esboo3y
class WeekScreen extends StatefulWidget {
  final List<AcademicEvent>? initialEvents;
  final List<CourseProgressData>? coursesProgress;

  // callback yerga3 mawa3eed el reminder mn member 3 3ashan ne-schedule beha
  final List<DateTime> Function(AcademicEvent event)? onGetReminderTimes;

  const WeekScreen({
    super.key,
    this.initialEvents,
    this.coursesProgress,
    this.onGetReminderTimes,
  });

  @override
  State<WeekScreen> createState() => _WeekScreenState();
}

class _WeekScreenState extends State<WeekScreen> {
  late DateTime _currentWeekStart;
  late List<AcademicEvent> _events;

  @override
  void initState() {
    super.initState();
    _currentWeekStart = _getStartOfWeek(DateTime.now());
    _events = List<AcademicEvent>.from(
      widget.initialEvents ?? PlannerMockData.getInitialEvents(),
    );
    _initNotifications();
  }

  // benetlob permission el notifications awel ma el shasha tefta7
  Future<void> _initNotifications() async {
    await NotificationScheduler.instance.requestPermissions();
  }

  // bengeeb awel youm fel esboo3 (el sabt)
  DateTime _getStartOfWeek(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    return normalized.subtract(Duration(days: normalized.weekday % 7));
  }

  DateTime get _currentWeekEnd =>
      _currentWeekStart.add(const Duration(days: 6, hours: 23, minutes: 59));

  void _goToPreviousWeek() {
    setState(() {
      _currentWeekStart = _currentWeekStart.subtract(const Duration(days: 7));
    });
  }

  void _goToNextWeek() {
    setState(() {
      _currentWeekStart = _currentWeekStart.add(const Duration(days: 7));
    });
  }

  void _jumpToCurrentWeek() {
    setState(() {
      _currentWeekStart = _getStartOfWeek(DateTime.now());
    });
  }

  // ta7deeth event ba3d el ta3deel
  void _handleEventUpdated(AcademicEvent updatedEvent) {
    setState(() {
      final index = _events.indexWhere((e) => e.id == updatedEvent.id);
      if (index != -1) {
        _events[index] = updatedEvent;
      }
    });
  }

  // mas7 event men el list
  void _handleEventDeleted(String eventId) {
    setState(() {
      _events.removeWhere((e) => e.id == eventId);
    });
  }

  // taghyeer 7alet el event men el card 3ala tool
  Future<void> _quickMarkCompleted(
    AcademicEvent event,
    EventStatus status,
  ) async {
    final updated = event.copyWith(status: status);
    await NotificationScheduler.instance.cancelEventReminders(
      eventId: event.id,
    );
    _handleEventUpdated(updated);
  }

  String _dayHeaderTitle(DateTime day) {
    const dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final name = dayNames[day.weekday % 7];
    return '$name • ${day.day}/${day.month}';
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = DateTime.now();

    // ayyam el esboo3 el 7 (mn el sabt lel gom3a)
    final weekDays = List.generate(
      7,
      (index) => _currentWeekStart.add(Duration(days: index)),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('WeekWise Planner'),
        actions: [
          // zorar yeftah shashet el academic progress
          IconButton(
            icon: const Icon(Icons.insights_outlined),
            tooltip: 'Academic Progress',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProgressScreen(
                    courses: widget.coursesProgress,
                    upcomingDeadlines: _events,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          WeeklyNavigation(
            weekStart: _currentWeekStart,
            weekEnd: _currentWeekEnd,
            onPreviousWeek: _goToPreviousWeek,
            onNextWeek: _goToNextWeek,
            onTodayPressed: _jumpToCurrentWeek,
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 24),
              itemCount: weekDays.length,
              itemBuilder: (context, index) {
                final day = weekDays[index];
                final dayEvents =
                    _events.where((e) => _isSameDay(e.dateTime, day)).toList()
                      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

                final isToday = _isSameDay(day, today);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                      child: Row(
                        children: [
                          Text(
                            _dayHeaderTitle(day),
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isToday
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurface,
                            ),
                          ),
                          if (isToday) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary.withOpacity(
                                  0.15,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Today',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (dayEvents.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: Text(
                          'No events scheduled',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      )
                    else
                      ...dayEvents.map(
                        (event) => EventCard(
                          event: event,
                          onStatusChanged: (newStatus) =>
                              _quickMarkCompleted(event, newStatus),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EventDetailScreen(
                                  event: event,
                                  onEventUpdated: _handleEventUpdated,
                                  onEventDeleted: _handleEventDeleted,
                                  onGetReminderTimes: widget.onGetReminderTimes,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
