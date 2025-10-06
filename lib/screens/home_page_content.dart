import 'package:blinkit_ui_task/screens/homescreen.dart';
import 'package:blinkit_ui_task/screens/print_screen.dart';
import 'package:flutter/material.dart';
import 'categories_screen.dart';
import 'shoping_screen.dart';

class home_page_content extends StatefulWidget {
  const home_page_content({super.key});

  @override
  State<home_page_content> createState() => _home_page_contentState();
}

class _home_page_contentState extends State<home_page_content> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const Homescreen(),
    const ShopingScreen(),
    const CategoriesScreen(),
    const PrintScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Order'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.print), label: 'Print'),
        ],
      ),
    );
  }
}
