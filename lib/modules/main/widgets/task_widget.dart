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
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),

        decoration: BoxDecoration(
            color: AppColors.primaryColor.withOpacity(.1),
            borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.all(10),
         child: Column(
          children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_box,color: Colors.green),
                  const SizedBox(width: 5),
                  Text("مهمة ${index+1}"),
                ],
              ),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
              elevation: 1,
              color: AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                  side:
                      BorderSide(color: AppColors.primaryColor.withOpacity(.5)),
                  borderRadius: BorderRadius.circular(10)),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Text("فترة البداية: ", style: TextStyle(fontSize: 10)),
                   Spacer(),
                    Icon(Icons.access_alarm,size: 15),
                    SizedBox(width: 5),

                    Text("9:00 صباحاً", style: TextStyle(fontSize: 10)),

                  ],
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.zero,
              elevation: 1,
              color: AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                  side:
                      BorderSide(color: AppColors.primaryColor.withOpacity(.5)),
                  borderRadius: BorderRadius.circular(10)),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Text("فترة النهاية:", style: TextStyle(fontSize: 10)),
                    Spacer(),
                    Icon(Icons.access_alarm,size: 15),
                    SizedBox(width: 5),
                    Text("12:00 مساء", style: TextStyle(fontSize: 10)),

                  ],
                ),
              ),
            ),
           ],
        ),
      ),
    );
  }
}
