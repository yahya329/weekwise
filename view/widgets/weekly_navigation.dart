import 'package:flutter/material.dart';

// widget el tanaqol bein el asabee3 (elly fat, el 7aly, w elly gay)
class WeeklyNavigation extends StatelessWidget {
  final DateTime weekStart;
  final DateTime weekEnd;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;
  final VoidCallback onTodayPressed;

  const WeeklyNavigation({
    super.key,
    required this.weekStart,
    required this.weekEnd,
    required this.onPreviousWeek,
    required this.onNextWeek,
    required this.onTodayPressed,
  });

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rangeText = '${_formatDate(weekStart)} - ${_formatDate(weekEnd)}, ${weekEnd.year}';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: onPreviousWeek,
              icon: const Icon(Icons.chevron_left),
              tooltip: 'Previous Week',
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  rangeText,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                // zorar yeraga3na lel esboo3 el 7aly bsor3a
                InkWell(
                  onTap: onTodayPressed,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    child: Text(
                      'Jump to Current Week',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: onNextWeek,
              icon: const Icon(Icons.chevron_right),
              tooltip: 'Next Week',
            ),
          ],
        ),
      ),
    );
  }
}