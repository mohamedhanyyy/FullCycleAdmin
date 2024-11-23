import 'package:flutter/material.dart';

class TaskLocationWidget extends StatelessWidget {
  const TaskLocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: (){},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Text("الرياض طريق العلا  "),
                Text("(انقر لفتح الموقع في خرائط جوجل) ",style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15
                ),),
              ],
            ),
            const SizedBox(height:5),
            Align(
                alignment: Alignment.topCenter,
                child: Image.asset('assets/images/map.png')),
          ],
        ),
      ),
    );
  }
}
