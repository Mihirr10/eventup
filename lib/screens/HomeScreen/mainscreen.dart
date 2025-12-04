import 'package:eventup/services/favorite_binding.dart';
import 'package:flutter/material.dart';
import 'package:eventup/screens/FavoriteScreen/favoritesscreen.dart';
import 'package:eventup/screens/TicketScreen/ticketscreen.dart';
import 'package:eventup/screens/ProfileScreen/profilescreen.dart';
import 'package:eventup/screens/ExploreScreen/explorescreen.dart';
import 'package:eventup/screens/HomeScreen/homepage.dart';
import 'package:get/get.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    Homepage(),
    Explorescreen(),

    // FavoriteScreen(),
    Navigator(
      key: Get.nestedKey(1),
      onGenerateRoute: (settings) {
        return GetPageRoute(
          settings: settings,
          page: () => FavoriteScreen(),
          binding: FavoriteBinding(),
        );
      },
    ),
    Ticketscreen(),
    Profilescreen(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        backgroundColor: Colors.white,
        selectedItemColor: const Color.fromARGB(255, 91, 73, 190),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 0 ? Icons.home_filled : Icons.home_outlined,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 1
                  ? Icons.search_rounded
                  : Icons.search_outlined,
            ),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 2
                  ? Icons.favorite
                  : Icons.favorite_border_outlined,
            ),
            label: 'Favourites',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 3
                  ? Icons.confirmation_num
                  : Icons.confirmation_num_outlined,
            ),
            label: 'Tickets',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 4
                  ? Icons.account_circle
                  : Icons.account_circle_outlined,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
