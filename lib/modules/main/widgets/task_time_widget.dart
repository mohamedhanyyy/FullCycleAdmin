import 'package:flutter/material.dart';

class TaskInformationWidget extends StatelessWidget {
  const TaskInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      child: const Column(
        children: [
          Row(
            children: [
              Text("موعد الحضور:   ",style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),),
              Text("9:00 صباحا ",style: TextStyle(color: Colors.green,
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),),
            ],
          ),
          SizedBox(height: 10),

          Row(
            children: [
              Text("موعد الانصراف:   ",style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),),
              Text("1:00 مساء",style: TextStyle(color: Colors.red,
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),),
            ],
          ),
          SizedBox(height: 15),
          Row(
            children: [
              Text("المكسب:   ",style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),),
              Text("100 ريال",style: TextStyle(color: Colors.green,
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),),
            ],
          ),
          SizedBox(height: 10),

          Row(
            children: [
              Text("ملاحظات:   ",style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),),
              Flexible(
                child: Text(" يجب عليك الحضور في الموعد ولا تنس تسجيل الدخول",style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

