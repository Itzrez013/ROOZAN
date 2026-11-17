import 'package:flutter/material.dart';

class TodaySectionHeader extends StatelessWidget {
  const TodaySectionHeader({
    required this.selectedDate,
    required this.remainingTaskCount,
    super.key,
  });

  final DateTime selectedDate;
  final int remainingTaskCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Today's Tasks", style: theme.textTheme.headlineMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                _formatDate(selectedDate),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            Text(
              '$remainingTaskCount ${remainingTaskCount == 1 ? 'task' : 'tasks'} left',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${weekdays[date.weekday - 1]}, ${months[date.month - 1]} ${date.day}';
  }
}
