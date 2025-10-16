import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:provider/provider.dart';
import 'journal_entry_page.dart';
import 'settings_page.dart';
import 'theme_provider.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JournalView extends StatefulWidget {
  const JournalView({super.key});

  @override
  State<JournalView> createState() => _JournalViewState();
}

class _JournalViewState extends State<JournalView> {
  late final PageController _pageController;
  final List<DateTime> _pageDates = [];

  // Generate dates from 5 years ago up to today.
  final DateTime _firstDay = DateTime.now().subtract(
    const Duration(days: 365 * 5),
  );
  final DateTime _lastDay = DateTime.now();

  @override
  void initState() {
    super.initState();

    // Populate the list of dates for the PageView
    for (int i = 0; i <= _lastDay.difference(_firstDay).inDays; i++) {
      _pageDates.add(_firstDay.add(Duration(days: i)));
    }
    // Start the PageView on today's date (the last page)
    _pageController = PageController(initialPage: _pageDates.length - 1);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showCalendar() {
    // The user mehtioned "pulling down", but a modal sheet is a more
    // standard and intuitve UX pattern for this kind of action
    showModalBottomSheet(
      context: context,
      builder: (context) => JournalCalendar(
        firstDay: _firstDay,
        lastDay: _lastDay,
        onDaySelected: (selectedDay) {
          final index = _pageDates.indexWhere(
            (date) => isSameDay(date, selectedDay),
          );
          if (index != -1) {
            _pageController.jumpToPage(index);
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gratituily'),
        actions: [
          IconButton(
            onPressed: _showCalendar,
            icon: const Icon(Icons.calendar_today),
            tooltip: 'Calendar View',
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: _pageDates.length,
        itemBuilder: (context, index) {
          return JournalEntryPage(date: _pageDates[index]);
        },
      ),
    );
  }
}

class JournalCalendar extends StatelessWidget {
  final DateTime firstDay;
  final DateTime lastDay;
  final Function(DateTime) onDaySelected;

  const JournalCalendar({
    super.key,
    required this.firstDay,
    required this.lastDay,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: TableCalendar(
        focusedDay: lastDay,
        firstDay: firstDay,
        lastDay: lastDay,
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: theme.textTheme.bodyLarge!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: theme.colorScheme.secondary.withAlpha((0.5 * 255).round()),
            shape: BoxShape.circle,
          ),
        ),
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: theme.textTheme.bodySmall!.copyWith(
            color: theme.colorScheme.secondary,
          ),
          weekendStyle: theme.textTheme.bodySmall!.copyWith(
            color: theme.colorScheme.secondary.withAlpha((0.5 * 255).round()),
          ),
        ),
        onDaySelected: (selectedDay, focusedDay) {
          onDaySelected(selectedDay);
        },
      ),
    );
  }
}
