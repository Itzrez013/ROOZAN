import '../models/schedule_item.dart';

List<ScheduleItem> createMockScheduleItems(DateTime today) {
  final date = DateTime(today.year, today.month, today.day);

  return [
    ScheduleItem(
      id: 'flutter-onboarding',
      title: 'Finish Flutter onboarding',
      startsAt: date.add(const Duration(hours: 9)),
      type: ScheduleItemType.task,
    ),
    ScheduleItem(
      id: 'team-meeting',
      title: 'Team meeting',
      startsAt: date.add(const Duration(hours: 11, minutes: 30)),
      type: ScheduleItemType.event,
    ),
    ScheduleItem(
      id: 'read-pages',
      title: 'Read 20 pages',
      startsAt: date.add(const Duration(hours: 19)),
      type: ScheduleItemType.task,
    ),
    ScheduleItem(
      id: 'weekly-review',
      title: 'Weekly review',
      startsAt: date.add(const Duration(days: 2, hours: 10)),
      type: ScheduleItemType.task,
    ),
    ScheduleItem(
      id: 'project-planning',
      title: 'Project planning',
      startsAt: date.add(const Duration(days: 4, hours: 14)),
      type: ScheduleItemType.event,
    ),
    ScheduleItem(
      id: 'journal-note',
      title: 'Remember to take a break',
      startsAt: date.add(const Duration(hours: 15)),
      type: ScheduleItemType.note,
    ),
  ];
}
