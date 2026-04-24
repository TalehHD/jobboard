import 'package:flutter/material.dart';
import 'screens/jobs_screen.dart';
import 'screens/profile_screen.dart';

void main() => runApp(const JobBoardApp());

class JobBoardApp extends StatelessWidget {
  const JobBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0; // [cite: 91]
  final List<Widget> _screens = [
    const JobsScreen(),
    const ProfileScreen(),
  ]; // [cite: 92]

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex], // [cite: 97]
      bottomNavigationBar: BottomNavigationBar(
        // [cite: 98]
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index), // [cite: 101]
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: 'İş İlanları',
          ), // [cite: 103]
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ), // [cite: 104]
        ],
      ),
    );
  }
}
