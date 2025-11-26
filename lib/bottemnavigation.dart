import 'package:assignment/Homefile.dart';
import 'package:assignment/Setting.dart';
import 'package:assignment/mapscreen.dart';
import 'package:assignment/todoscreen.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class Bottemnavigation extends StatefulWidget {
  const Bottemnavigation({super.key});

  @override
  State<Bottemnavigation> createState() => _BottemnavigationState();
}

class _BottemnavigationState extends State<Bottemnavigation> {
  int _selectIndex= 0;

  final List<Widget> _pages=[
    HomeScreen(),
    Mapscreen(),
    Todoscreen(),
    Setting(),
  ];

  void _onItemTapped(int index){
    setState(() {
      _selectIndex=index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectIndex],

      // ⭐ Curved Bottom Navigation ⭐
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectIndex,
        height: 60,
        backgroundColor: Colors.transparent,
        color: Colors.green.shade400,
        buttonBackgroundColor: Colors.green.shade700,
        animationDuration: Duration(milliseconds: 300),
        items: const [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.location_on_rounded, size: 30, color: Colors.white),
          Icon(Icons.today_outlined, size: 30, color: Colors.white),
          Icon(Icons.settings, size: 30, color: Colors.white),
        ],
        onTap: _onItemTapped,
      ),
    );
  }
}
