import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../widgets/day_widget.dart';

class CustomCalendar extends StatefulWidget {
  final int initialYear;
  final int initialMonth;

  const CustomCalendar({
    super.key,
    required this.initialYear,
    required this.initialMonth,
  });

  @override
  _CustomCalendarState createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  late int currentYear;
  late int currentMonth;
  List<DateTime> days = [];

  @override
  void initState() {
    super.initState();
    currentYear = widget.initialYear;
    currentMonth = widget.initialMonth;
    days = _generateDaysInMonth(currentYear, currentMonth);
  }

  List<DateTime> _generateDaysInMonth(int year, int month) {
    int daysInMonth = DateUtils.getDaysInMonth(year, month);
    return List<DateTime>.generate(
      daysInMonth,
      (index) => DateTime(year, month, index + 1),
    );
  }

  void _goToPreviousMonth() {

    if(DateTime.now().year<=2024 && DateTime.now().month>=currentMonth)
      {
        return;
      }
      setState(() {
      if (currentMonth == 1) {
        currentMonth = 12;
        currentYear -= 1;
      } else {
        currentMonth -= 1;
      }
      days = _generateDaysInMonth(currentYear, currentMonth);
    });
  }

  void _goToNextMonth() {
    setState(() {
      if (currentMonth == 12) {
        currentMonth = 1;
        currentYear += 1;
      } else {
        currentMonth += 1;
      }
      days = _generateDaysInMonth(currentYear, currentMonth);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
            DateFormat.yMMMM().format(DateTime(currentYear, currentMonth))),
        actions: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: _goToPreviousMonth,
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: _goToNextMonth,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: 0.7,
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,
          ),
          itemCount: days.length,
          itemBuilder: (context, index) {
            DateTime date = days[index];
            return DayWidget(
              date: date,
              times: const ['12:00 PM', '04:00 PM'], // Example time slots
              price: '100.00', //
              // Example price
            );
          },
        ),
      ),
    );
  }
}
