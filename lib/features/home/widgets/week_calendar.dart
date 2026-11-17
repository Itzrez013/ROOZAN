import 'package:flutter/material.dart';

import '../models/schedule_item.dart';
import 'week_day_item.dart';

class WeekCalendar extends StatelessWidget {
  const WeekCalendar({
    required this.selectedDate,
    required this.scheduleItems,
    required this.onDateSelected,
    required this.onPreviousWeek,
    required this.onNextWeek,
    super.key,
  });

  final DateTime selectedDate;
  final List<ScheduleItem> scheduleItems;
  final ValueChanged<DateTime> onDateSelected;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final weekStart = _startOfWeek(selectedDate);
    final dates = List.generate(
      7,
      (index) => weekStart.add(Duration(days: index)),
    );

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _weekLabel(weekStart),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            IconButton(
              tooltip: 'Previous week',
              onPressed: onPreviousWeek,
              icon: const Icon(Icons.chevron_left),
              visualDensity: VisualDensity.compact,
            ),
            IconButton(
              tooltip: 'Next week',
              onPressed: onNextWeek,
              icon: const Icon(Icons.chevron_right),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (final date in dates)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: WeekDayItem(
                    date: date,
                    isSelected: _sameDay(date, selectedDate),
                    hasScheduledItems: scheduleItems.any(
                      (item) =>
                          item.type != ScheduleItemType.note &&
                          _sameDay(item.startsAt, date),
                    ),
                    onTap: () => onDateSelected(date),
                  ),
                ),
              ),
          ],
        ),
        Divider(
          height: 28,
          color: colors.outlineVariant.withValues(alpha: 0.35),
        ),
      ],
    );
  }

  DateTime _startOfWeek(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return day.subtract(Duration(days: day.weekday - DateTime.monday));
  }

  bool _sameDay(DateTime first, DateTime second) =>
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;

  String _weekLabel(DateTime weekStart) {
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
    final weekEnd = weekStart.add(const Duration(days: 6));
    if (weekStart.month == weekEnd.month) {
      return '${months[weekStart.month - 1]} ${weekStart.year}';
    }
    return '${months[weekStart.month - 1]} – ${months[weekEnd.month - 1]} ${weekEnd.year}';
  }
}
