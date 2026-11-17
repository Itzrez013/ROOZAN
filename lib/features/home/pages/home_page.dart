import 'package:flutter/material.dart';

import '../../../core/storage/app_preferences.dart';
import '../data/mock_schedule_items.dart';
import '../models/schedule_item.dart';
import '../widgets/add_item_bottom_sheet.dart';
import '../widgets/add_item_button.dart';
import '../widgets/home_header.dart';
import '../widgets/schedule_list.dart';
import '../widgets/today_section_header.dart';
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
    final selectedItems =
        _scheduleItems
            .where(
              (item) =>
                  item.type != ScheduleItemType.note &&
                  _sameDay(item.startsAt, _selectedDate),
            )
            .toList()
          ..sort((first, second) => first.startsAt.compareTo(second.startsAt));
    final remainingTaskCount = selectedItems
        .where(
          (item) => item.type == ScheduleItemType.task && !item.isCompleted,
        )
        .length;

    return Scaffold(
      floatingActionButton: AddItemButton(onPressed: _showAddItemSheet),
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
              TodaySectionHeader(
                selectedDate: _selectedDate,
                remainingTaskCount: remainingTaskCount,
              ),
              const SizedBox(height: 16),
              ScheduleList(
                items: selectedItems,
                onTaskCompletionChanged: _setTaskCompletion,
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

  void _setTaskCompletion(String itemId, bool isCompleted) {
    final index = _scheduleItems.indexWhere((item) => item.id == itemId);
    if (index < 0) {
      return;
    }
    setState(() {
      _scheduleItems[index] = _scheduleItems[index].copyWith(
        isCompleted: isCompleted,
      );
    });
  }

  bool _sameDay(DateTime first, DateTime second) =>
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;

  Future<void> _showAddItemSheet() {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: false,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) =>
          AddItemBottomSheet(onItemSelected: _showCreationPlaceholder),
    );
  }

  void _showCreationPlaceholder(ScheduleItemType type) {
    Navigator.of(context).pop();
    final label = switch (type) {
      ScheduleItemType.task => 'Task',
      ScheduleItemType.event => 'Event',
      ScheduleItemType.note => 'Note',
    };
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$label creation is coming soon.')));
  }
}
