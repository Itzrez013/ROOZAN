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
    final firstTaskTop = tester.getTopLeft(
      find.text('Finish Flutter onboarding'),
    );
    final eventTop = tester.getTopLeft(find.text('Team meeting'));
    final secondTaskTop = tester.getTopLeft(find.text('Read 20 pages'));
    expect(firstTaskTop.dy, lessThan(eventTop.dy));
    expect(eventTop.dy, lessThan(secondTaskTop.dy));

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
    expect(find.text(_formattedDate(emptyDate)), findsOneWidget);

    await tester.tap(find.byTooltip('Next week'));
    await tester.pumpAndSettle();
    expect(find.byType(EmptySchedule), findsOneWidget);
    expect(
      find.text(_formattedDate(emptyDate.add(const Duration(days: 7)))),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip('Previous week'));
    await tester.pumpAndSettle();
    expect(find.byType(EmptySchedule), findsOneWidget);
    expect(find.text(_formattedDate(emptyDate)), findsOneWidget);
  });

  testWidgets(
    'shows add-item choices and placeholder feedback on compact size',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: HomePage(isDarkMode: false, onThemeModeChanged: (_) {}),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const ValueKey('add-item-button')));
      await tester.pumpAndSettle();

      expect(find.text('Add to your schedule'), findsOneWidget);
      expect(find.text('Task'), findsOneWidget);
      expect(find.text('Event'), findsOneWidget);
      expect(find.text('Note'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Note'));
      await tester.pumpAndSettle();
      expect(find.text('Note creation is coming soon.'), findsOneWidget);
    },
  );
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

String _formattedDate(DateTime date) =>
    '${_weekdayName(date.weekday)}, ${_monthName(date.month)} ${date.day}';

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
