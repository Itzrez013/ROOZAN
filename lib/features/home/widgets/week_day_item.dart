import 'package:flutter/material.dart';

class WeekDayItem extends StatelessWidget {
  const WeekDayItem({
    required this.date,
    required this.isSelected,
    required this.hasScheduledItems,
    required this.onTap,
    super.key,
  });

  final DateTime date;
  final bool isSelected;
  final bool hasScheduledItems;
  final VoidCallback onTap;

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foregroundColor = isSelected ? colors.onPrimary : colors.onSurface;

    return Semantics(
      key: ValueKey('calendar-day-${date.year}-${date.month}-${date.day}'),
      button: true,
      selected: isSelected,
      label: '${_weekdays[date.weekday - 1]} ${date.day}',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          constraints: const BoxConstraints(minHeight: 88),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? colors.primary : colors.surface,
            borderRadius: BorderRadius.circular(20),
            border: isSelected
                ? null
                : Border.all(
                    color: colors.outlineVariant.withValues(alpha: 0.45),
                  ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _weekdays[date.weekday - 1],
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: isSelected
                      ? colors.onPrimary.withValues(alpha: 0.8)
                      : colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                '${date.day}',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: foregroundColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 5,
                child: hasScheduledItems
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          color: isSelected ? colors.onPrimary : colors.primary,
                          shape: BoxShape.circle,
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
