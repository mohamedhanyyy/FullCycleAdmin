import 'package:flutter/material.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/modules/calender/screens/calender_screen.dart';

import '../../main/screens/main_screen.dart';
import '../../profile/screens/account_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const MainScreen(),
    CustomCalendar(year: 2022,month: 9,),
    const AccountScreen(),
  ];

  // Update the selected index
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task),
            label: 'مهماتي',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'حسابي',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedLabelStyle: const TextStyle(
          color: AppColors.primaryColor,
        ),
        unselectedLabelStyle: const TextStyle(color: Colors.grey),
        // fixedColor: Colors.red,

        type: BottomNavigationBarType.fixed,
        unselectedItemColor: Colors.grey,
        selectedItemColor: AppColors.primaryColor,
        onTap: _onItemTapped, // Set the new index on tap
      ),
    );
  }
}
