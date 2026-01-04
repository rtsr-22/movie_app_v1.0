import 'package:flutter/material.dart';
import 'package:movie_app/pages/discover_page.dart';
import 'package:movie_app/pages/home_page.dart';
import 'package:movie_app/pages/library_page.dart';
import 'package:movie_app/widgets/bottom_navigation.dart';


class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomePageState();
}

class _HomePageState extends State<HomeUI> {
  int _currentIndex = 0;

  void _onTabChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      // ✅ ONLY THIS PART MATTERS
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          HomePage(),      // your existing UI
          DiscoverPage(),  // your existing UI
          LibraryPage(),   // your existing UI
        ],
      ),

      bottomNavigationBar: BottomNavigation(
        currentIndex: _currentIndex,
        onTap: _onTabChanged,
      ),
    );
  }
}
