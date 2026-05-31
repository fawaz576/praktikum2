import 'package:flutter/material.dart';
import 'welcome_page.dart';
import 'category_page.dart';
import 'profile_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => MainNavigationState();
}

class MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;
  final GlobalKey<NavigatorState> bookTabKey = GlobalKey<NavigatorState>();

  void onNavbarTapped(int index) {
    if (index == 1 && currentIndex == 1) {
      bookTabKey.currentState?.popUntil((route) => route.isFirst);
    }
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // SOLUSI ERROR: Menghapus 'const' dari WelcomePage() karena mengandung fungsi dinamis
    final List<Widget> pages = [
      WelcomePage(),
      Navigator(
        key: bookTabKey,
        initialRoute: '/',
        onGenerateRoute: (RouteSettings settings) {
          return MaterialPageRoute(
            builder: (BuildContext context) => const CategoryPage(),
            settings: settings,
          );
        },
      ),
      const ProfilePage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onNavbarTapped,
          backgroundColor: const Color(0xFF0288D1),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book),
              label: 'Movie',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_circle),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
