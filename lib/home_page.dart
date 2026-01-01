import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_task_flutter_developer/settings/images_setting.dart';
import 'package:test_task_flutter_developer/tab_screens/Product.dart';
import 'package:test_task_flutter_developer/tab_screens/catagories.dart';
import 'package:test_task_flutter_developer/tab_screens/favourite.dart';
import 'package:test_task_flutter_developer/tab_screens/profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var _selectedIndex = 0;
  void _navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [Product(), Catagories(), Favourite(), Profile()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        backgroundColor: Colors.black,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(AppImagesPath.ProductIcon),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(AppImagesPath.catagoriesIcon),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favourites',
          ),
          BottomNavigationBarItem(
            //('assets/person.png')
            icon: Image.asset(AppImagesPath.profileIcon),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _navigateBottomBar,
        type: BottomNavigationBarType.fixed,
      ),
      body: _pages[_selectedIndex],
    );
  }
}
