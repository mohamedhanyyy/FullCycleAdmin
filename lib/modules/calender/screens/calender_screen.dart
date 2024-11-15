import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomCalendar extends StatefulWidget {
  final int year;
  final int month;

  CustomCalendar({super.key, required this.year, required this.month});

  @override
  _CustomCalendarState createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  List<DateTime> days = [];

  @override
  void initState() {
    super.initState();
    days = _generateDaysInMonth(widget.year, widget.month);
  }

  List<DateTime> _generateDaysInMonth(int year, int month) {
    int daysInMonth = DateUtils.getDaysInMonth(year, month);
    return List<DateTime>.generate(
      daysInMonth,
          (index) => DateTime(year, month, index + 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(DateFormat.yMMMM().format(DateTime(widget.year, widget.month))),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, // Number of days per row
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
                price: '100.00', // Example price
              );


          },
        ),
      ),
    );
  }
}

class DayWidget extends StatelessWidget {
  final DateTime date;
  final List<String> times;
  final String price;

  const DayWidget({
    Key? key,
    required this.date,
    required this.times,
    required this.price,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20,),
          Text(
            DateFormat('MM/dd').format(date),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if(date.day%2==0)
         ...[
           for (var time in times)
             Text(
               time,
               style: const TextStyle(fontSize: 12),
             ),
           const SizedBox(height: 8),
           Text(
             'ريال $price',
             style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold,
             color: Colors.green),
           ),
         ]

          else
            ...[
              const SizedBox(height: 20),
              const Text("لا يوجد مهام")
            ]
        ],
      ),
    );
  }
}
