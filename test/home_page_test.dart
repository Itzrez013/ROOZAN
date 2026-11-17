import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roozan/core/storage/app_preferences.dart';
import 'package:roozan/core/theme/app_theme.dart';
import 'package:roozan/features/home/pages/home_page.dart';
import 'package:roozan/features/home/widgets/empty_schedule.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferences.init();
  });

  testWidgets('shows timed items in order and updates remaining tasks', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: HomePage(isDarkMode: false, onThemeModeChanged: (_) {}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Finish Flutter onboarding'), findsOneWidget);
    expect(find.text('Team meeting'), findsOneWidget);
    expect(find.text('Read 20 pages'), findsOneWidget);
    expect(find.text('Remember to take a break'), findsNothing);
    expect(find.text('2 tasks left'), findsOneWidget);

    final firstTask = find.byTooltip('Mark task complete').first;
    await tester.tap(firstTask);
    await tester.pumpAndSettle();
    expect(find.text('1 task left'), findsOneWidget);
  });

  testWidgets('selects an empty day and supports week navigation', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        home: HomePage(isDarkMode: true, onThemeModeChanged: (_) {}),
      ),
    );
    await tester.pumpAndSettle();

    final today = DateTime.now();
    final emptyDate = today.weekday < DateTime.sunday
        ? today.add(const Duration(days: 1))
        : today.subtract(const Duration(days: 1));
    final dayKey =
        'calendar-day-${emptyDate.year}-${emptyDate.month}-${emptyDate.day}';

    await tester.tap(find.byKey(ValueKey(dayKey)));
    await tester.pumpAndSettle();

    expect(find.byType(EmptySchedule), findsOneWidget);
    expect(
      find.text(
        '${_weekdayName(emptyDate.weekday)}, ${_monthName(emptyDate.month)} ${emptyDate.day}',
      ),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Next week'));
    await tester.pumpAndSettle();
    expect(find.byType(EmptySchedule), findsOneWidget);
    await tester.tap(find.byTooltip('Previous week'));
    await tester.pumpAndSettle();
    expect(find.byType(EmptySchedule), findsOneWidget);
  });
}

String _weekdayName(int weekday) => const [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
][weekday - 1];

String _monthName(int month) => const [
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
][month - 1];
