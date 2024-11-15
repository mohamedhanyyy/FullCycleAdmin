import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:newflutter/core/resources/styles.dart';
import 'package:newflutter/modules/main/widgets/task_widget.dart';

import '../../../core/resources/colors.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  final imageUrls = [
    'https://images.inc.com/uploaded_files/image/1024x576/getty_481292845_77896.jpg',
    'https://images.inc.com/uploaded_files/image/1024x576/getty_481292845_77896.jpg',
    'https://images.inc.com/uploaded_files/image/1024x576/getty_481292845_77896.jpg',
    'https://images.inc.com/uploaded_files/image/1024x576/getty_481292845_77896.jpg',
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          titleTextStyle: black16W400,
          title: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: RichText(
                  text: TextSpan(
                      text: 'حياك الله محمد هاني',
                      style: primary14W400,
                      children: [
                    TextSpan(
                      text:
                          '  (${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year})',
                      style: primary12W400,
                    )
                  ]))),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 200,
                      viewportFraction: 1,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: true,
                      autoPlay: true,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                    items: imageUrls.map((url) {
                      return Builder(
                        builder: (BuildContext context) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              url,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                  Positioned(
                    bottom: 10.0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: imageUrls.asMap().entries.map((entry) {
                        return GestureDetector(
                          onTap: () => setState(() {
                            _currentIndex = entry.key;
                          }),
                          child: Container(
                            width: 20,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 4.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              shape: BoxShape.rectangle,
                              color: _currentIndex == entry.key
                                  ? AppColors.primaryColor
                                  : Colors.white,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text("مهام اليوم ", style: primary16W500),
              const SizedBox(height: 10),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  itemExtent: 200,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return TaskWidget(index: index);
                  },
                  shrinkWrap: true,
                  itemCount: 4,
                  physics: const BouncingScrollPhysics(),
                ),
              ),
              const SizedBox(height: 10),
              const Text('فترة اليوم', style: primary16W500),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: AppColors.primaryColor
                  )
                ),
                child: const Column(
                  children: [
                    Text(" من الساعة 9 صباحا  -  حتي الساعة 12 صباحا"),
                   SizedBox(height: 20),
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.monetization_on_outlined,color: Colors.green),

                        Text("الربح الكلي",style: primary14W500),
                        SizedBox(width: 5),
                        Text('200 ريال',style: primary18W500,)
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
