import 'package:flutter/material.dart';

import '../models/schedule_item.dart';

class ScheduleItemCard extends StatelessWidget {
  const ScheduleItemCard({
    required this.item,
    required this.onCompletionChanged,
    super.key,
  });

  final ScheduleItem item;
  final ValueChanged<bool> onCompletionChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isTask = item.type == ScheduleItemType.task;
    final accentColor = isTask ? colors.primary : colors.secondary;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.4)),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 4, color: accentColor),
            const SizedBox(width: 14),
            SizedBox(
              width: 58,
              child: Text(
                _formatTime(item.startsAt),
                style: Theme.of(context).textTheme.labelMedium
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  item.title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    decoration: item.isCompleted
                        ? TextDecoration.lineThrough
                        : null,
                    color: item.isCompleted
                        ? colors.onSurfaceVariant
                        : colors.onSurface,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (isTask)
              IconButton(
                tooltip: item.isCompleted
                    ? 'Mark task incomplete'
                    : 'Mark task complete',
                onPressed: () => onCompletionChanged(!item.isCompleted),
                icon: Icon(
                  item.isCompleted
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: item.isCompleted
                      ? colors.primary
                      : colors.onSurfaceVariant,
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(right: 14),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: colors.secondaryContainer,
                  child: Icon(
                    Icons.event_outlined,
                    size: 17,
                    color: colors.onSecondaryContainer,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour < 12 ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }
}
