import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DayWidget extends StatelessWidget {
  final DateTime date;
  final List<String> times;
  final String price;

  const DayWidget({
    super.key,
    required this.date,
    required this.times,
    required this.price,
  });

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
          const SizedBox(height: 20),
          Text(
            DateFormat('MM/dd').format(date),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (date.day % 2 == 0) ...[
            for (var time in times)
              Text(
                time,
                style: const TextStyle(fontSize: 12),
              ),
            const SizedBox(height: 8),
            Text(
              'ريال $price',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ] else ...[
            const SizedBox(height: 20),
            const Text("لا يوجد فترة"),
          ],
        ],
      ),
    );
  }
}
