import 'package:event/app_theme.dart';
import 'package:event/create_event_screen.dart';
import 'package:event/nav_bar_icon.dart';
import 'package:event/tabs/home/home_tab.dart';
import 'package:event/tabs/love/love_tab.dart';
import 'package:event/tabs/map_tab.dart';
import 'package:event/tabs/profile/profile_tab.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<Widget> tabs = [HomeTab(), MapTab(), LoveTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        color: AppTheme.primary,

        shape: CircularNotchedRectangle(),
        notchMargin: 5,
        clipBehavior: Clip.antiAlias,
        child: BottomNavigationBar(
          elevation: 0,
          currentIndex: currentIndex,
          onTap: (index) {
            if (currentIndex == index) return;
            currentIndex = index;
            setState(() {});
          },
          items: [
            BottomNavigationBarItem(
              icon: NavBarIcon(imageName: "home"),
              label: "Home",
              activeIcon: NavBarIcon(imageName: "home_active"),
            ),
            BottomNavigationBarItem(
              icon: NavBarIcon(imageName: "map"),
              label: "Map",
              activeIcon: NavBarIcon(imageName: "map_active"),
            ),
            BottomNavigationBarItem(
              icon: NavBarIcon(imageName: "love"),
              label: "Love",
              activeIcon: NavBarIcon(imageName: "love_active"),
            ),
            BottomNavigationBarItem(
              icon: NavBarIcon(imageName: "profile"),
              label: "Profile",
              activeIcon: NavBarIcon(imageName: "profile_active"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            Navigator.of(context).pushNamed(CreateEventScreen.routeName),
        child: Icon(Icons.add, size: 36),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
