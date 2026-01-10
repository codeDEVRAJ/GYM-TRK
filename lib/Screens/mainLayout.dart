import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/Home.dart';
import 'package:gym_tracker/Screens/activityPage.dart';
import 'package:gym_tracker/Screens/profilePage.dart';
class Mainlayout extends StatefulWidget {
  const Mainlayout({super.key});

  @override
  State<Mainlayout> createState() => _MainlayoutState();
}

class _MainlayoutState extends State<Mainlayout> {
  int _CurrentIndex = 0;
  final List<Widget> _pages = [
    Home(),
    Activitypage(),
    Profilepage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_CurrentIndex],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _CurrentIndex,
          selectedItemColor: Colors.red,
          unselectedItemColor: Colors.white,
          elevation: 2,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            setState(() {
              _CurrentIndex = index;
            });
          },
          backgroundColor: Colors.black,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home , size: 30,) , label: "Home" ),
              BottomNavigationBarItem(
                icon: Icon(Icons.monitor_heart_outlined, size: 30),
                label: "Activity",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline, size: 30),
                label: "Profile",
              )
        
      ]),

    );
  }
}
