import 'package:flutter/material.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/modules/main/widgets/task_time_widget.dart';
import 'package:newflutter/modules/main/widgets/task_widget.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';

import '../widgets/appbar_title_widget.dart';
import '../widgets/task_location_widget.dart';

class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({super.key});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const AppbarTitleWidget()),
        body: const DefaultTabController(
          length: 3,
          child: Column(
            children: [
              TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.black,
                tabAlignment: TabAlignment.fill,
                indicatorWeight: 3,
                indicatorColor: AppColors.blue,
                tabs: [
                  Tab(text: 'مهام الفترة'),
                  Tab(text: 'معلومات الفترة'),
                  Tab(text: 'الموقع'),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: TabBarView(
                  children: [
                    TasksWidget(),
                    TaskInformationWidget(),
                    TaskLocationWidget(),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 50),
          child: CustomElevatedButton(onTap: () {}, buttonText: 'ابدا الفترة'),
        ),
      ),
    );
  }
}
