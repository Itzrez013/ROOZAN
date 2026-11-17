import 'package:flutter/material.dart';

import '../models/schedule_item.dart';
import 'empty_schedule.dart';
import 'schedule_item_card.dart';

class ScheduleList extends StatelessWidget {
  const ScheduleList({
    required this.items,
    required this.onTaskCompletionChanged,
    super.key,
  });

  final List<ScheduleItem> items;
  final void Function(String itemId, bool isCompleted) onTaskCompletionChanged;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const EmptySchedule();
    }

    return Column(
      children: [
        for (var index = 0; index < items.length; index++) ...[
          if (index > 0) const SizedBox(height: 10),
          ScheduleItemCard(
            item: items[index],
            onCompletionChanged: (isCompleted) =>
                onTaskCompletionChanged(items[index].id, isCompleted),
          ),
        ],
      ],
    );
  }
}
