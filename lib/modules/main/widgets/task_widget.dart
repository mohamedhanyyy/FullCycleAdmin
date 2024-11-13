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
        decoration: BoxDecoration(
            color: AppColors.primaryColor.withOpacity(.1),
            borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.all(10),
        // margin: const EdgeInsets.only(bottom: 10),
        child: Column(
          children: [
            Card(
              margin: EdgeInsets.zero,
              elevation: 1,
              color: AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                  side: const BorderSide(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(10)),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Text("9:00 AM", style: TextStyle(fontSize: 12)),
                    SizedBox(
                      width: 20,
                    ),
                    Text("فترة البداية ", style: TextStyle(fontSize: 12)),
                    Icon(Icons.access_alarm),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              margin: EdgeInsets.zero,
              elevation: 1,
              color: AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                  side: const BorderSide(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(10)),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Text("9:00 AM", style: TextStyle(fontSize: 12)),
                    SizedBox(
                      width: 20,
                    ),
                    Text("فترة النهاية ", style: TextStyle(fontSize: 12)),
                    Icon(Icons.access_alarm),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),

            Card(
              margin: const EdgeInsets.symmetric(horizontal: 0),
              elevation: 1,

              color: AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                  side: const BorderSide(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(10)),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.monetization_on,color: Colors.green,),

                    Text("  ربح 200 ريال", style: TextStyle(fontSize: 12)),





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
