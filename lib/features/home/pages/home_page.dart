import 'package:flutter/material.dart';

import '../../../core/storage/app_preferences.dart';
import '../data/mock_schedule_items.dart';
import '../models/schedule_item.dart';
import '../widgets/home_header.dart';
import '../widgets/week_calendar.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    required this.isDarkMode,
    required this.onThemeModeChanged,
    super.key,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeModeChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late DateTime _selectedDate;
  late final List<ScheduleItem> _scheduleItems;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _scheduleItems = createMockScheduleItems(_selectedDate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(
                userName: AppPreferences.userName,
                isDarkMode: widget.isDarkMode,
                onThemeModeChanged: widget.onThemeModeChanged,
              ),
              const SizedBox(height: 28),
              WeekCalendar(
                selectedDate: _selectedDate,
                scheduleItems: _scheduleItems,
                onDateSelected: (date) => setState(() => _selectedDate = date),
                onPreviousWeek: () => _changeWeek(-1),
                onNextWeek: () => _changeWeek(1),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      "Today's Tasks",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  Text(
                    '${_selectedDate.month}/${_selectedDate.day}/${_selectedDate.year}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Your selected day will appear here.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _changeWeek(int weeks) {
    setState(() {
      _selectedDate = _selectedDate.add(Duration(days: 7 * weeks));
    });
  }
}
