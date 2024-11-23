import 'package:flutter/material.dart';
import 'package:newflutter/modules/main/screens/task_details_screen.dart';
import 'package:newflutter/services/navigation/navigation.dart';

import '../../../core/resources/colors.dart';

class TasksWidget extends StatefulWidget {
  const TasksWidget({super.key});

  @override
  State<TasksWidget> createState() => _TasksWidgetState();
}

class _TasksWidgetState extends State<TasksWidget> {
  List<bool> tasksStatus = [];

  List<String> tasks = [
    'مهمة ١',
    'مهمة ٢',
    'مهمة ٣',
    'مهمة ٤',
    'مهمة ٥',
    'مهمة ٦'
  ];
  @override
  void initState() {
    super.initState();
    for (int i=0;i<tasks.length;i++) {
      tasksStatus.add(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: tasks.map((e) {
        return CheckboxListTile(
            title: Text(
              e,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            activeColor: Colors.green,
            checkColor: AppColors.whiteColor,
            value: tasksStatus[tasks.indexOf(e)],
            onChanged: (val) {
              tasksStatus[tasks.indexOf(e)] = val!;
              setState(() {});
            });
      }).toList(),
    );
  }
}

class TaskItemWidget extends StatelessWidget {
  const TaskItemWidget({super.key, required this.index});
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
            const Icon(Icons.check_box, color: Colors.green),
            const SizedBox(width: 5),
            Text("مهمة ${index + 1}"),
          ],
        ),
      ),
    );
  }
}
