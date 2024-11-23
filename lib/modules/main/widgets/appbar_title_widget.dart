import 'package:flutter/material.dart';

class AppbarTitleWidget extends StatelessWidget {
  const AppbarTitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(
              'https://www.eventbookings.com/wp-content/uploads/2024/01/Different-Types-of-Events-in-2024-Which-is-Right-for-You.jpg'),
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'جمع التبرعات',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text('الرياض، الجامع الكبير',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                )),
          ],
        ),
      ],
    );
  }
}
