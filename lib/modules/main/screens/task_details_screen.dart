import 'package:flutter/material.dart';
import 'package:newflutter/core/resources/colors.dart';

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: const Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://www.eventbookings.com/wp-content/uploads/2024/01/Different-Types-of-Events-in-2024-Which-is-Right-for-You.jpg',
                      ),
                      radius: 40,
                    ),
                    SizedBox(width: 16.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'جمع التبرعات',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(Icons.location_on, size: 16),
                              SizedBox(width: 5),
                              Text('الرياض،المنفوحة'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Tab Bar
              const TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.black,
                tabAlignment: TabAlignment.fill,
                indicatorWeight: 3,
                indicatorColor: AppColors.blue,
                tabs: [
                  Tab(text: 'التوقيت'),
                  Tab(text: 'المكان'),
                  Tab(text: 'المهام'),
                ],
              ),
              const SizedBox(height: 50),
              Expanded(
                child: TabBarView(
                  children: [
                    firstTabWidget(),
                    secondTabWidget(),
                    thirdTabWidget(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  thirdTabWidget() {
    return Column(
      children: [
        CheckboxListTile(
          value: true,
          onChanged: (v) {},
          title: Text('مهمة 1'),
          checkColor: AppColors.primaryColor,
          activeColor: Colors.grey[300],

          ),
        CheckboxListTile(
          value: true,
          onChanged: (v) {},
          title: Text('مهمة 2'),
          checkColor: AppColors.primaryColor,
          activeColor: Colors.grey[300],

        ),
        CheckboxListTile(
          value: true,
          onChanged: (v) {},
          checkColor: AppColors.primaryColor,
          activeColor: Colors.grey[300],

          title: Text('مهمة 3'),
        ),
        CheckboxListTile(
          value: true,
          onChanged: (v) {},
          title: Text('مهمة 4'),
          checkColor: AppColors.primaryColor,
          activeColor: Colors.grey[300],

        ),
        CheckboxListTile(
          value: true,
          onChanged: (v) {},
          title: Text('مهمة 5'),
          checkColor: AppColors.primaryColor,
          activeColor: Colors.grey[300],

        ),
      ],
    );
  }

  secondTabWidget() => Align(
      alignment: Alignment.topCenter,
      child: Image.asset('assets/images/map.png'));

  Padding firstTabWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDetailCard('الحضور', '06:00 م', Colors.green),
              _buildDetailCard('الانصراف', '02:00 ص', Colors.red),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDetailCard('الخصوم', '0.00', Colors.red),
              _buildDetailCard('الكسب', '200.00', Colors.green),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard(String title, String value, Color color) {
    return Card(
      elevation: 4.0,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 16.0, color: Colors.grey[700]),
            ),
            const SizedBox(height: 8.0),
            Text(
              value,
              style: TextStyle(
                fontSize: 20.0,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
