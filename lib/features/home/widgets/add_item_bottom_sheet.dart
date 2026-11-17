import 'package:flutter/material.dart';

import '../models/schedule_item.dart';

class AddItemBottomSheet extends StatelessWidget {
  const AddItemBottomSheet({required this.onItemSelected, super.key});

  final ValueChanged<ScheduleItemType> onItemSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.outlineVariant,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Add to your schedule', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),
            _AddItemOption(
              title: 'Task',
              icon: Icons.check_circle_outline,
              backgroundColor: colors.primaryContainer,
              foregroundColor: colors.onPrimaryContainer,
              onTap: () => onItemSelected(ScheduleItemType.task),
            ),
            _AddItemOption(
              title: 'Event',
              icon: Icons.event_outlined,
              backgroundColor: colors.secondaryContainer,
              foregroundColor: colors.onSecondaryContainer,
              onTap: () => onItemSelected(ScheduleItemType.event),
            ),
            _AddItemOption(
              title: 'Note',
              icon: Icons.sticky_note_2_outlined,
              backgroundColor: colors.surfaceContainerHighest,
              foregroundColor: colors.onSurfaceVariant,
              onTap: () => onItemSelected(ScheduleItemType.note),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddItemOption extends StatelessWidget {
  const _AddItemOption({
    required this.title,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: backgroundColor,
        child: Icon(icon, color: foregroundColor),
      ),
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
