enum ScheduleItemType { task, event, note }

class ScheduleItem {
  const ScheduleItem({
    required this.id,
    required this.title,
    required this.startsAt,
    required this.type,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final DateTime startsAt;
  final ScheduleItemType type;
  final bool isCompleted;

  ScheduleItem copyWith({bool? isCompleted}) {
    return ScheduleItem(
      id: id,
      title: title,
      startsAt: startsAt,
      type: type,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
