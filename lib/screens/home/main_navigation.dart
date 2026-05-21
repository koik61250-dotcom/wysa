import 'package:flutter/material.dart';
import '../../widgets/bottom_nav.dart';
import '../mood/mood_history_screen.dart';
import '../profile/profile_screen.dart';
import 'home_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  void goToTab(int index) {
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onOpenMoodHistory: () => goToTab(1)),
      const MoodHistoryScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: WysaBottomNav(
        currentIndex: selectedIndex,
        onTap: goToTab,
      ),
    );
  }
}
