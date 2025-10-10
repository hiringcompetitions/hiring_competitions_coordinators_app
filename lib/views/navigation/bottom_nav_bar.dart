import 'package:flutter/material.dart';
import 'package:hiring_competitions_coordinators_app/views/home/home_page.dart';
import 'package:hiring_competitions_coordinators_app/views/search/search_page.dart';

import '../profile/profile_page.dart';

class BottomNavBar extends StatefulWidget {
  final int? initialIndex;
  
  BottomNavBar({super.key, this.initialIndex});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  late int _currentIndex;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex ?? 0;
    _pages = [
      HomePage(onNavigateToSearch: () => changeIndex(1)),
      SearchPage(),
      ProfilePage(),
    ];
  }

  void changeIndex(int value) {
    setState(() {
      _currentIndex = value;
      print(_currentIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _currentIndex == 0,
      onPopInvoked: (bool didPop) async {
        if (!didPop && _currentIndex != 0) {
          setState(() {
            _currentIndex = 0;
          });
        }
      },
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          onTap: (value) => changeIndex(value),
          currentIndex: _currentIndex,
          selectedItemColor: Colors.black87,
          unselectedItemColor: Colors.black54,
          backgroundColor: Colors.white,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
        body: IndexedStack(
          index: _currentIndex,
          children: _pages,
        ),
      ),
    );
  }
}