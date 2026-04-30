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
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(185, 219, 215, 215),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 170, 170, 170),
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
      ),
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
        backgroundColor: const Color.fromARGB(
          255,
          170,
          170,
          170,
        ), // Bütün panelin arxa fonunu boz edir
        selectedItemColor: const Color.fromARGB(
          255,
          90,
          90,
          90,
        ), // Seçilmiş ikonun rəngi
        unselectedItemColor: Colors.black54, // Seçilməmiş ikonun rəngi
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            label: 'İş Elanları',
          ), // [cite: 103]
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Mənim Profilim',
          ), // [cite: 104]
        ],
      ),
    );
  }
}
