import 'package:flutter/material.dart';
import 'package:newflutter/modules/main/screens/task_details_screen.dart';
import 'package:newflutter/services/navigation/navigation.dart';

import '../../../core/resources/colors.dart';

class TaskWidget extends StatelessWidget {
  const TaskWidget({super.key, required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavigation.navigate(const TaskDetailsScreen());
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
           children: [
            const Icon(Icons.check_box,color: Colors.green),
            const SizedBox(width: 5),
            Text("مهمة ${index+1}"),
          ],
        ),
      ),
    );
  }
}
